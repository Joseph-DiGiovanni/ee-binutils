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

extern int sn_stdout;

/* In sn-msg.c: the messages, and the source line they quote.  */

extern int sn_second_pass;
extern void sn_note_line PARAMS ((const char *));
extern void sn_note_statement PARAMS ((const char *));
extern void sn_progress PARAMS ((const char *));
extern const char *sn_banner PARAMS ((void));
extern char *sn_full_path PARAMS ((const char *));
extern void sn_message PARAMS ((const char *, unsigned int, const char *,
				const char *));

#endif /* PS2EEAS_H */
