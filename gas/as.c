/* as.c - GAS main program.
   Copyright (C) 1987, 90, 91, 92, 93, 94, 95, 96, 97, 98, 1999
   Free Software Foundation, Inc.

   This file is part of GAS, the GNU Assembler.

   GAS is free software; you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation; either version 2, or (at your option)
   any later version.

   GAS is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with GAS; see the file COPYING.  If not, write to the Free
   Software Foundation, 59 Temple Place - Suite 330, Boston, MA
   02111-1307, USA. */

/*
 * Main program for AS; a 32-bit assembler of GNU.
 * Understands command arguments.
 * Has a few routines that don't fit in other modules because they
 * are shared.
 *
 *
 *			bugs
 *
 * : initialisers
 *	Since no-one else says they will support them in future: I
 * don't support them now.
 *
 */

/* For fopencookie (EE_WIN32_TEXT_IO), before any header; config.h
   comes only with as.h.  */
#define _GNU_SOURCE
#include "ansidecl.h"

#define COMMON

#include "as.h"
#include "ps2eeas.h"
#include "subsegs.h"
#include "output-file.h"
#include "sb.h"
#include "macro.h"

#ifdef EE_WIN32_TEXT_IO
/* On a Win32 host the standard input, output and error, and the files
   the assembler reads and writes as text, are in text mode: reading, CR
   LF becomes LF and a ^Z ends the file; writing, every LF becomes CR LF.
   The streams below do the same on a POSIX host, for compatibility with
   the 2.9-ee-991111b assembler; the standard streams are replaced
   before main runs.  */

struct text_file
{
  FILE *f;			/* The file underneath.  */
  long pos;			/* Bytes read through the stream.  */
  int eof;			/* A ^Z was read.  */
};

static ssize_t
text_read (cookie, buf, size)
     void *cookie;
     char *buf;
     size_t size;
{
  struct text_file *t = (struct text_file *) cookie;
  size_t n = 0;
  int c;

  while (n < size && ! t->eof && (c = getc (t->f)) != EOF)
    {
      if (c == 0x1a)
	{
	  t->eof = 1;
	  break;
	}
      if (c == '\r')
	{
	  int d = getc (t->f);

	  if (d == '\n')
	    c = '\n';
	  else if (d != EOF)
	    ungetc (d, t->f);
	}
      buf[n++] = c;
    }
  t->pos += n;
  return n;
}

static ssize_t
text_write (cookie, buf, size)
     void *cookie;
     const char *buf;
     size_t size;
{
  struct text_file *t = (struct text_file *) cookie;
  size_t i;

  for (i = 0; i < size; i++)
    {
      if (buf[i] == '\n' && putc ('\r', t->f) == EOF)
	return -1;
      if (putc (buf[i], t->f) == EOF)
	return -1;
    }
  return size;
}

/* Only what ftell and the listing's fseek to a position it got from
   ftell need: positions count the bytes read through the stream.  */

static int
text_seek (cookie, off, whence)
     void *cookie;
     off64_t *off;
     int whence;
{
  struct text_file *t = (struct text_file *) cookie;
  long target = *off;
  char buf[512];

  if (whence == SEEK_CUR && target == 0)
    {
      *off = t->pos;
      return 0;
    }
  if (whence != SEEK_SET || fseek (t->f, 0, SEEK_SET) != 0)
    return -1;
  t->pos = 0;
  t->eof = 0;
  while (t->pos < target)
    {
      size_t want = target - t->pos;

      if (text_read (t, buf, want < sizeof buf ? want : sizeof buf) <= 0)
	break;
    }
  *off = t->pos;
  return 0;
}

static int
text_close (cookie)
     void *cookie;
{
  struct text_file *t = (struct text_file *) cookie;
  int ret = fclose (t->f);

  free (t);
  return ret;
}

static FILE *
text_stream (f, mode)
     FILE *f;
     const char *mode;
{
  struct text_file *t;
  cookie_io_functions_t io;

  t = (struct text_file *) xmalloc (sizeof *t);
  t->f = f;
  t->pos = 0;
  t->eof = 0;
  io.read = text_read;
  io.write = text_write;
  io.seek = text_seek;
  io.close = text_close;
  return fopencookie (t, mode, io);
}

/* Open NAME as a text file, for reading if MODE is "r", else for
   writing.  */

FILE *
text_fopen (name, mode)
     const char *name;
     const char *mode;
{
  FILE *f = fopen (name, *mode == 'r' ? "r" : "w");

  if (f == NULL)
    return NULL;
  return text_stream (f, *mode == 'r' ? "r" : "w");
}

static void text_io_init PARAMS ((void)) __attribute__ ((constructor));

static void
text_io_init ()
{
  FILE *f;

  if ((f = text_stream (stdin, "r")) != NULL)
    stdin = f;
  if ((f = text_stream (stdout, "w")) != NULL)
    stdout = f;
  if ((f = text_stream (stderr, "w")) != NULL)
    {
      setvbuf (f, NULL, _IONBF, 0);
      stderr = f;
    }
}
#endif /* EE_WIN32_TEXT_IO */

#ifndef HAVE_ITBL_CPU
#define itbl_parse(itbl_file) 1
#define itbl_init()
#endif

#ifdef HAVE_SBRK
#ifdef NEED_DECLARATION_SBRK
extern PTR sbrk ();
#endif
#endif

static void dump_statistics PARAMS ((void));
static void perform_an_assembly_pass PARAMS ((int argc, char **argv));
static int macro_expr PARAMS ((const char *, int, sb *, int *));

int listing;			/* true if a listing is wanted */

static char *listing_filename = NULL;	/* Name of listing file.  */

/* Type of debugging to generate.  */

enum debug_info_type debug_type = DEBUG_NONE;

/* Maximum level of macro nesting.  */

int max_macro_nest = 100;

char *myname;			/* argv[0] */
#ifdef BFD_ASSEMBLER
segT reg_section, expr_section;
segT text_section, data_section, bss_section;
#endif

/* The default obstack chunk size.  If we set this to zero, the
   obstack code will use whatever will fit in a 4096 byte block.  */
int chunksize = 0;

/* To monitor memory allocation more effectively, make this non-zero.
   Then the chunk sizes for gas and bfd will be reduced.  */
int debug_memory = 0;

/* We build a list of defsyms as we read the options, and then define
   them after we have initialized everything.  */

struct defsym_list
{
  struct defsym_list *next;
  char *name;
  valueT value;
};

static struct defsym_list *defsyms;

static void parse_args PARAMS ((int *, char ***));

#ifdef USE_EMULATIONS
#define EMULATION_ENVIRON "AS_EMULATION"

extern struct emulation mipsbelf, mipslelf, mipself;
extern struct emulation mipsbecoff, mipslecoff, mipsecoff;
extern struct emulation i386coff, i386elf;

static struct emulation *const emulations[] = { EMULATIONS };
static const int n_emulations = sizeof (emulations) / sizeof (emulations[0]);

static void select_emulation_mode PARAMS ((int, char **));

static void
select_emulation_mode (argc, argv)
     int argc;
     char **argv;
{
  int i;
  char *p, *em = 0;

  for (i = 1; i < argc; i++)
    if (!strncmp ("--em", argv[i], 4))
      break;

  if (i == argc)
    goto do_default;

  p = strchr (argv[i], '=');
  if (p)
    p++;
  else
    p = argv[i+1];

  if (!p || !*p)
    as_fatal (_("missing emulation mode name"));
  em = p;

 do_default:
  if (em == 0)
    em = getenv (EMULATION_ENVIRON);
  if (em == 0)
    em = DEFAULT_EMULATION;

  if (em)
    {
      for (i = 0; i < n_emulations; i++)
	if (!strcmp (emulations[i]->name, em))
	  break;
      if (i == n_emulations)
	as_fatal (_("unrecognized emulation name `%s'"), em);
      this_emulation = emulations[i];
    }
  else
    this_emulation = emulations[0];

  this_emulation->init ();
}

const char *
default_emul_bfd_name ()
{
  abort ();
  return NULL;
}

void
common_emul_init ()
{
  this_format = this_emulation->format;

  if (this_emulation->leading_underscore == 2)
    this_emulation->leading_underscore = this_format->dfl_leading_underscore;

  if (this_emulation->default_endian != 2)
    target_big_endian = this_emulation->default_endian;

  if (this_emulation->fake_label_name == 0)
    {
      if (this_emulation->leading_underscore)
	this_emulation->fake_label_name = "L0\001";
      else
	/* What other parameters should we test?  */
	this_emulation->fake_label_name = ".L0\001";
    }
}
#endif

static long start_time;


/* The command line: options and exactly one input file, whose name
   with .o in place of its extension is the default output file.
   Errors are reported as "(COMMAND LINE) : error:
   ..." and end the program with status 3.  */

static void sn_command_line_error PARAMS ((const char *));

/* The input file's name as given on the command line.  */
char *sn_input_file;

/* Nonzero if messages go to the standard output (--stdout).  */
int sn_stdout;

/* Nonzero if local constants go into the symbol table
   (--keep-constants).  */
int sn_keep_constants;

static void
sn_command_line_error (text)
     const char *text;
{
  sn_message (NULL, 0, "error", text);
  xexit (3);
}

static const char sn_usage[] = "Usage ps2eeas <options> <input file>\n";

static const char sn_help[] = "\
Common options are :\n\
-a[list-options]     produce listing (not implemented)\n\
--defsym sym=value   define integer symbol\n\
-G<size>             set size of data items placed in.sdata/.sbss\n\
-g                   produce debug info\n\
--help               print help\n\
-I directory         specify directory to search for include files\n\
-L                   output local symbol information\n\
-MD <filename>       produce GNU Make dependency file\n\
--keep-locals        same as -L\n\
--keep-constants     output constants in symbol table\n\
-o <output file>     specify output file name\n\
-sn                  activate SN Systems' extensions\n\
--version            print version information\n\
--stdout             print error messages on stdout rather than stderr\n\
-W                   disable warnings\n\
-Wdivbug-on          enable warnings about auto-padding of illegal div \
instructions\n\
-no-align            disable data auto-alignment\n\
-no-align-warn       disable data auto-alignment, but warn about \
mis-aligned data\n\
\n\
@<file name>         include text of file as it it was on the command line\n";

/* Whether S is empty or all decimal digits.  */

static int
sn_digits (s)
     const char *s;
{
  for (; *s; s++)
    if (! isdigit ((unsigned char) *s))
      return 0;
  return 1;
}

/* Append the words of the file NAME (an @file argument) to ARGS.  */

static void
sn_read_args_file (name, args, nargs, maxargs)
     const char *name;
     char ***args;
     int *nargs;
     int *maxargs;
{
  FILE *f = fopen (name, "r");
  char word[4096];
  int c, n;

  if (f == NULL)
    {
      char *m = xmalloc (strlen (name) + 32);

      sprintf (m, "Could not open file %s", name);
      sn_command_line_error (m);
    }
  n = 0;
  do
    {
      c = getc (f);
      if (c == EOF || isspace (c))
	{
	  if (n > 0)
	    {
	      if (*nargs == *maxargs)
		{
		  *maxargs = *maxargs * 2 + 8;
		  *args = (char **) xrealloc (*args,
					      *maxargs * sizeof (char *));
		}
	      word[n] = 0;
	      (*args)[(*nargs)++] = xstrdup (word);
	      n = 0;
	    }
	}
      else if (n < (int) sizeof word - 1)
	word[n++] = c;
    }
  while (c != EOF);
  fclose (f);
}

static void
parse_args (pargc, pargv)
     int *pargc;
     char ***pargv;
{
  char **args;
  int nargs, maxargs, i;
  char *input = NULL;
  char *output = NULL;
  int verbose = 0;

  /* The arguments, with @files expanded.  */
  maxargs = *pargc + 8;
  args = (char **) xmalloc (maxargs * sizeof (char *));
  nargs = 0;
  for (i = 1; i < *pargc; i++)
    {
      char *a = (*pargv)[i];

      if (a[0] == '@')
	sn_read_args_file (a + 1, &args, &nargs, &maxargs);
      else
	{
	  if (nargs == maxargs)
	    {
	      maxargs = maxargs * 2 + 8;
	      args = (char **) xrealloc (args, maxargs * sizeof (char *));
	    }
	  args[nargs++] = a;
	}
    }

  if (nargs == 0 || strcmp (args[0], "--") == 0)
    {
      printf ("%s\n", sn_banner ());
      fputs (sn_usage, stdout);
      xexit (1);
    }

  sn_progress (sn_banner ());
  sn_progress ("First pass...");

  for (i = 0; i < nargs; i++)
    {
      char *a = args[i];
      char *arg = NULL;
      int bad = 0;
      int start = i;

      if (a[0] != '-')
	{
	  if (input != NULL)
	    sn_command_line_error ("Multiple input files specified");
	  input = a;
	  continue;
	}

      /* Options with an operand: joined or the next argument.  */
      if (a[1] == 'o' || a[1] == 'I' || (a[1] == 'M' && a[2] == 'D')
	  || (a[1] == 'G' && a[2] == 0))
	{
	  int skip = a[1] == 'M' ? 3 : 2;

	  if (a[skip] != 0)
	    arg = a + skip;
	  else if (i + 1 < nargs)
	    arg = args[++i];
	  else
	    {
	      char m[64];

	      sprintf (m, "Missing operand for command line option -%c",
		       a[1]);
	      if (a[1] == 'G')
		bad = 1;
	      else
		sn_command_line_error (m);
	    }
	}

      if (bad)
	;
      else if (a[1] == 'o')
	output = arg;
      else if (a[1] == 'I')
	add_include_dir (arg);
      else if (a[1] == 'M' && a[2] == 'D')
	start_dependencies (arg);
      else if (a[1] == 'G')
	{
	  if (a[2] != 0 && ! sn_digits (a + 2))
	    bad = 1;
	  else if (arg != NULL && ! sn_digits (arg))
	    bad = 1;
	  else
	    md_parse_option ('G', a[2] != 0 ? a + 2 : arg);
	}
      else if (strcmp (a, "--help") == 0)
	{
	  printf ("%s\n", sn_banner ());
	  fputs (sn_usage, stdout);
	  fputs (sn_help, stdout);
	}
      else if (strcmp (a, "--version") == 0
	       || strcmp (a, "-v") == 0 || strcmp (a, "-V") == 0)
	{
	  if (! verbose)
	    printf ("%s\n", sn_banner ());
	  verbose = 1;
	}
      else if (strcmp (a, "--stdout") == 0)
	sn_stdout = 1;
      else if (strcmp (a, "-L") == 0 || strcmp (a, "--keep-locals") == 0)
	flag_keep_locals = 1;
      else if (strcmp (a, "--keep-constants") == 0)
	sn_keep_constants = 1;
      else if (strcmp (a, "-W") == 0)
	flag_no_warnings = 1;
      else if (strcmp (a, "--defsym") == 0 && i + 1 < nargs
	       && strchr (args[i + 1], '=') != NULL)
	{
	  char *s = xstrdup (args[++i]);
	  char *e = strchr (s, '=');
	  struct defsym_list *n;

	  *e++ = 0;
	  n = (struct defsym_list *) xmalloc (sizeof *n);
	  n->next = defsyms;
	  n->name = s;
	  n->value = strtol (e, (char **) NULL, 0);
	  defsyms = n;
	}
      else if (strcmp (a, "-R") == 0)
	sn_command_line_error ("Option -R not supported");
      else if ((a[1] == 'O' || a[1] == 'g') && sn_digits (a + 2))
	{
	  const char *level = a + 2;

	  /* A level of its own takes the next argument if that starts
	     with a digit: "-g 9x.s" is an error.  */
	  if (a[2] == 0 && i + 1 < nargs
	      && isdigit ((unsigned char) args[i + 1][0]))
	    {
	      level = args[++i];
	      if (! sn_digits (level))
		bad = 1;
	    }
	  /* -g (but -g0) writes .mdebug.  */
	  if (a[1] == 'g')
	    sn_debug = *level == 0 || atoi (level) != 0;
	}
      else if (a[1] == 'a' && strspn (a + 2, "cdhlmns=") == strlen (a + 2))
	;
      else if (strcmp (a, "-mabi=eabi") == 0 || strcmp (a, "-mabi=32") == 0
	       || strcmp (a, "-mabi=o64") == 0
	       || strcmp (a, "-mabi=n32") == 0
	       || strcmp (a, "-mabi=64") == 0
	       || strcmp (a, "-sn") == 0 || strcmp (a, "-nocpp") == 0
	       || strcmp (a, "-Wdivbug-on") == 0
	       || strcmp (a, "-no-align") == 0
	       || strcmp (a, "-no-align-warn") == 0
	       || (a[1] != 0 && a[2] == 0 && strchr ("wXZDJKMf", a[1])))
	/* Accepted; they change nothing in the output.  */
	;
      else
	bad = 1;

      if (bad)
	{
	  /* The message quotes the command line from this option on.  */
	  size_t len = 64;
	  int j;
	  char *m;

	  for (j = start; j < nargs; j++)
	    len += strlen (args[j]) + 1;
	  m = xmalloc (len);
	  strcpy (m, "Error in command line option \"");
	  for (j = start; j < nargs; j++)
	    {
	      if (j > start)
		strcat (m, " ");
	      strcat (m, args[j]);
	    }
	  strcat (m, "\"");
	  sn_command_line_error (m);
	}
    }

  if (input == NULL)
    sn_command_line_error ("No input file specified");
  {
    FILE *f = fopen (input, "r");

    if (f == NULL)
      {
	char *m = xmalloc (strlen (input) + 32);

	sprintf (m, "Could not open file %s", input);
	sn_command_line_error (m);
      }
    fclose (f);
  }
  sn_input_file = input;

  if (output == NULL)
    {
      /* The input's name with .o for its extension.  */
      char *base = input + strlen (input);
      char *dot = NULL;

      while (base > input && base[-1] != '/' && base[-1] != '\\')
	{
	  base--;
	  if (*base == '.' && dot == NULL)
	    dot = base;
	}
      if (dot == NULL)
	dot = input + strlen (input);
      output = xmalloc (dot - input + 3);
      memcpy (output, input, dot - input);
      strcpy (output + (dot - input), ".o");
    }
  out_file_name = output;

  /* The remaining argument is the input file.  */
  args = (char **) xmalloc (3 * sizeof (char *));
  args[0] = (*pargv)[0];
  args[1] = input;
  args[2] = NULL;
  *pargc = 2;
  *pargv = args;
}


int 
main (argc, argv)
     int argc;
     char **argv;
{
  int macro_alternate;
  int macro_strip_at;
  int keep_it;

  start_time = get_run_time ();

#if defined (HAVE_SETLOCALE) && defined (HAVE_LC_MESSAGES)
  setlocale (LC_MESSAGES, "");
#endif
  bindtextdomain (PACKAGE, LOCALEDIR);
  textdomain (PACKAGE);

  if (debug_memory)
    {
#ifdef BFD_ASSEMBLER
      extern long _bfd_chunksize;
      _bfd_chunksize = 64;
#endif
      chunksize = 64;
    }

#ifdef HOST_SPECIAL_INIT
  HOST_SPECIAL_INIT (argc, argv);
#endif

  myname = argv[0];
  xmalloc_set_program_name (myname);

  START_PROGRESS (myname, 0);

#ifndef OBJ_DEFAULT_OUTPUT_FILE_NAME
#define OBJ_DEFAULT_OUTPUT_FILE_NAME "a.out"
#endif

  out_file_name = OBJ_DEFAULT_OUTPUT_FILE_NAME;

  hex_init ();
#ifdef BFD_ASSEMBLER
  bfd_init ();
  bfd_set_error_program_name (myname);
#endif

#ifdef USE_EMULATIONS
  select_emulation_mode (argc, argv);
#endif

  PROGRESS (1);
  symbol_begin ();
  frag_init ();
  subsegs_begin ();
  parse_args (&argc, &argv);
  read_begin ();
  input_scrub_begin ();
  expr_begin ();

  if (flag_print_statistics)
    xatexit (dump_statistics);

  macro_alternate = 0;
  macro_strip_at = 0;
#ifdef TC_I960
  macro_strip_at = flag_mri;
#endif
#ifdef TC_A29K
  /* For compatibility with the AMD 29K family macro assembler
     specification.  */
  macro_alternate = 1;
  macro_strip_at = 1;
#endif

  macro_init (macro_alternate, flag_mri, macro_strip_at, macro_expr);

  PROGRESS (1);

#ifdef BFD_ASSEMBLER
  output_file_create (out_file_name);
  assert (stdoutput != 0);
#endif

#ifdef tc_init_after_args
  tc_init_after_args ();
#endif

  itbl_init ();

  /* Now that we have fully initialized, and have created the output
     file, define any symbols requested by --defsym command line
     arguments.  */
  while (defsyms != NULL)
    {
      symbolS *sym;
      struct defsym_list *next;

      sym = symbol_new (defsyms->name, absolute_section, defsyms->value,
			&zero_address_frag);
      symbol_table_insert (sym);
      next = defsyms->next;
      free (defsyms);
      defsyms = next;
    }

  PROGRESS (1);

  perform_an_assembly_pass (argc, argv);	/* Assemble it. */

  cond_finish_check (-1);

#ifdef md_end
  md_end ();
#endif

  if (seen_at_least_1_file ()
      && (flag_always_generate_output || had_errors () == 0))
    keep_it = 1;
  else
    keep_it = 0;

#if defined (BFD_ASSEMBLER) || !defined (BFD)
  /* This used to be done at the start of write_object_file in
     write.c, but that caused problems when doing listings when
     keep_it was zero.  This could probably be moved above md_end, but
     I didn't want to risk the change.  */
  subsegs_finish ();
#endif

  if (keep_it)
    write_object_file ();

#ifndef NO_LISTING
  listing_print (listing_filename);
#endif

#ifndef OBJ_VMS /* does its own file handling */
#ifndef BFD_ASSEMBLER
  if (keep_it)
#endif
    output_file_close (out_file_name);
#endif

  /* ps2eeas leaves the object it was writing when a bss section
     stopped it (see sn_write_object).  */
  if (had_errors () > 0 && ! flag_always_generate_output
      && ! sn_partial_object)
    keep_it = 0;

  if (!keep_it)
    unlink (out_file_name);

  input_scrub_end ();

  END_PROGRESS (myname);

  /* Use xexit instead of return, because under VMS environments they
     may not place the same interpretation on the value given.  */
  if (had_errors () > 0)
    xexit (3);

  /* Only generate dependency file if assembler was successful.  */
  print_dependencies ();

  xexit (EXIT_SUCCESS);
}

static void
dump_statistics ()
{
#ifdef HAVE_SBRK
  char *lim = (char *) sbrk (0);
#endif
  long run_time = get_run_time () - start_time;

  fprintf (stderr, _("%s: total time in assembly: %ld.%06ld\n"),
	   myname, run_time / 1000000, run_time % 1000000);
#ifdef HAVE_SBRK
  fprintf (stderr, _("%s: data size %ld\n"),
	   myname, (long) (lim - (char *) &environ));
#endif

  subsegs_print_statistics (stderr);
  write_print_statistics (stderr);
  symbol_print_statistics (stderr);
  read_print_statistics (stderr);

#ifdef tc_print_statistics
  tc_print_statistics (stderr);
#endif
#ifdef obj_print_statistics
  obj_print_statistics (stderr);
#endif
}


/*			perform_an_assembly_pass()
 *
 * Here to attempt 1 pass over each input file.
 * We scan argv[*] looking for filenames or exactly "" which is
 * shorthand for stdin. Any argv that is NULL is not a file-name.
 * We set need_pass_2 TRUE if, after this, we still have unresolved
 * expressions of the form (unknown value)+-(unknown value).
 *
 * Note the un*x semantics: there is only 1 logical input file, but it
 * may be a catenation of many 'physical' input files.
 */
static void 
perform_an_assembly_pass (argc, argv)
     int argc;
     char **argv;
{
  int saw_a_file = 0;
#ifdef BFD_ASSEMBLER
  flagword applicable;
#endif

  need_pass_2 = 0;

#ifndef BFD_ASSEMBLER
#ifdef MANY_SEGMENTS
  {
    unsigned int i;
    for (i = SEG_E0; i < SEG_UNKNOWN; i++)
      segment_info[i].fix_root = 0;
  }
  /* Create the three fixed ones */
  {
    segT seg;

#ifdef TE_APOLLO
    seg = subseg_new (".wtext", 0);
#else
    seg = subseg_new (".text", 0);
#endif
    assert (seg == SEG_E0);
    seg = subseg_new (".data", 0);
    assert (seg == SEG_E1);
    seg = subseg_new (".bss", 0);
    assert (seg == SEG_E2);
#ifdef TE_APOLLO
    create_target_segments ();
#endif
  }

#else /* not MANY_SEGMENTS */
  text_fix_root = NULL;
  data_fix_root = NULL;
  bss_fix_root = NULL;
#endif /* not MANY_SEGMENTS */
#else /* BFD_ASSEMBLER */
  /* Create the standard sections, and those the assembler uses
     internally.  */
  text_section = subseg_new (TEXT_SECTION_NAME, 0);
  data_section = subseg_new (DATA_SECTION_NAME, 0);
  bss_section = subseg_new (BSS_SECTION_NAME, 0);
  /* @@ FIXME -- we're setting the RELOC flag so that sections are assumed
     to have relocs, otherwise we don't find out in time. */
  applicable = bfd_applicable_section_flags (stdoutput);
  bfd_set_section_flags (stdoutput, text_section,
			 applicable & (SEC_ALLOC | SEC_LOAD | SEC_RELOC
				       | SEC_CODE | SEC_READONLY));
  /* @@ FIXME -- SEC_CODE seems to mean code only, rather than code possibly.*/
  bfd_set_section_flags (stdoutput, data_section,
			 applicable & (SEC_ALLOC | SEC_LOAD | SEC_RELOC));
  bfd_set_section_flags (stdoutput, bss_section, applicable & SEC_ALLOC);
  seg_info (bss_section)->bss = 1;
  subseg_new (BFD_ABS_SECTION_NAME, 0);
  subseg_new (BFD_UND_SECTION_NAME, 0);
  reg_section = subseg_new ("*GAS `reg' section*", 0);
  expr_section = subseg_new ("*GAS `expr' section*", 0);

#endif /* BFD_ASSEMBLER */

  subseg_set (text_section, 0);

  /* This may add symbol table entries, which requires having an open BFD,
     and sections already created, in BFD_ASSEMBLER mode.  */
  md_begin ();

#ifdef obj_begin
  obj_begin ();
#endif

  argv++;			/* skip argv[0] */
  argc--;			/* skip argv[0] */
  while (argc--)
    {
      if (*argv)
	{			/* Is it a file-name argument? */
	  PROGRESS (1);
	  saw_a_file++;
	  /* argv->"" if stdin desired, else->filename */
	  read_a_source_file (*argv);
	}
      argv++;			/* completed that argv */
    }
  if (!saw_a_file)
    read_a_source_file ("");
}				/* perform_an_assembly_pass() */

/* The interface between the macro code and gas expression handling.  */

static int
macro_expr (emsg, idx, in, val)
     const char *emsg;
     int idx;
     sb *in;
     int *val;
{
  char *hold;
  expressionS ex;

  sb_terminate (in);

  hold = input_line_pointer;
  input_line_pointer = in->ptr + idx;
  expression (&ex);
  idx = input_line_pointer - in->ptr;
  input_line_pointer = hold;

  if (ex.X_op != O_constant)
    as_bad ("%s", emsg);

  *val = (int) ex.X_add_number;

  return idx;
}

/* end of as.c */
