/* ps2eeas.h -- the interfaces of the ps2eeas code of GAS.
   Copyright (C) 2026 Free Software Foundation, Inc.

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
   along with GAS; see the file COPYING.  If not, write to
   the Free Software Foundation, 59 Temple Place - Suite 330, Boston, MA
   02111-1307, USA.  */

#ifndef PS2EEAS_H
#define PS2EEAS_H

/* In as.c: the command line.  */

extern char *sn_input_file;
extern int sn_stdout;
extern int sn_keep_constants;

/* In sn-msg.c: the messages, and the source line they quote.  */

extern int sn_second_pass;
extern void sn_note_line PARAMS ((const char *));
extern void sn_note_statement PARAMS ((const char *));
extern void sn_progress PARAMS ((const char *));
extern const char *sn_banner PARAMS ((void));
extern char *sn_full_path PARAMS ((const char *));
extern void sn_message PARAMS ((const char *, unsigned int, const char *,
				const char *));

/* In sn-elf.c: the object file.  */

/* A section as the object has it.  */
struct sn_section
{
  asection *sec;
  unsigned long type;
  unsigned long flags;
  unsigned long align;
  unsigned long size;
  unsigned long offset;
  unsigned long name;
  arelent **relocs;
  unsigned long nrelocs;
  unsigned long rel_name;
  unsigned long rel_offset;
};

/* The contents of a section left out of an sn_buf (see sn_put_section):
   SIZE bytes at AT in the buffer.  */
struct sn_hole
{
  unsigned long at;
  asection *sec;
  unsigned long size;
};

/* A buffer of LEN bytes, but for the SKIP bytes of the holes in it
   (sections, up to 2 GB, written from their frags by sn_output).  */
struct sn_buf
{
  unsigned char *p;
  unsigned long len;
  unsigned long max;
  unsigned long skip;
  struct sn_hole *holes;
  int nholes;
};

extern void sn_put PARAMS ((struct sn_buf *, const PTR, unsigned long));
extern void sn_put32 PARAMS ((struct sn_buf *, unsigned long));
extern void sn_put16 PARAMS ((struct sn_buf *, unsigned long));
extern void sn_align PARAMS ((struct sn_buf *, unsigned long));
extern unsigned long sn_string PARAMS ((struct sn_buf *, const char *));
extern int sn_rank PARAMS ((const char *));
extern unsigned long sn_shndx PARAMS ((asection *, struct sn_section *,
				       int));
extern int sn_kept_section_name PARAMS ((const char *));
extern void sn_keep_section PARAMS ((segT));
extern void sn_write_object PARAMS ((void));

/* In frags.c.  */

struct frchain;
extern long sn_frag_offset_in PARAMS ((struct frchain *, fragS *));
extern long sn_frag_offset_from PARAMS ((fragS *, long, fragS *));

#endif /* PS2EEAS_H */
