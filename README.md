# ps2-binutils

Assemblers, linkers and binary utilities for the PlayStation 2's processors, as shipped with the
console's development tools, built from GNU binutils: for the Emotion Engine (EE, MIPS R5900,
target `ee`), its vector units (target `ee-dvp`) and the I/O processor (IOP, MIPS R3000A, target
`mipsel-scei-elfl`).

This branch holds only this file and the licence. Each of the other branches builds one
release, forked from the public binutils sources, and builds the way binutils
of that time did: `configure`, `make`, `make install` from a separate build directory.

The releases of 1998 and 1999 are forked from the sources of 1999-05-03, the later ones from the
trunk of their time. The first fork point is sourceware commit `5b64ad42d3`, which joins the
1999-05-03 binutils import (`252b5132c7`, tag `binu_ss_19990502`) to the earlier GDB and Cygnus
history, so `git log` reaches back to 1988. That commit also carries GDB's `gdb`, `mmalloc`, `readline` and `sim`
directories; the first commit of each branch removes them, leaving exactly the binutils import.
`master` points at that fork point.

## Branches

### Emotion Engine

| Branch | Program | Host | Installs |
|---|---|---|---|
| `gas-990721` | GNU assembler 2.9-ee-990721 | Linux | `bin/ee-as`, `ee/bin/as` |
| `gas-991111` | GNU assembler 2.9-ee-991111 of the tool chain of the same name | Linux | `bin/ee-as`, `ee/bin/as` |
| `gas-991111b` | GNU assembler 2.9-ee-991111b | Windows (or Linux, `--enable-win32-compat`) | `bin/ee-as`, `ee/bin/as` |
| `gas-991111-01-noswap` | GNU assembler 2.9-ee-991111 of the regular 2.9-ee-991111-01 and 991111a tool chains, which never moves an instruction into a branch delay slot | Linux | `bin/ee-as`, `ee/bin/as` |
| `gas-991111-01` | the assembler of the 2.9-ee-991111-01 package for the DTL-S13010 (`ee-gcc2.9-991111-01-dtls13010`), which does | Linux | `bin/ee-as`, `ee/bin/as` |
| `binutils-991111-01` | all of the binutils 2.9-ee-991111 of that tool chain: the assembler of `gas-991111-01`, the linker and the binary utilities (target `ee`), and the assembler for the vector units (VU) and the DMA, VIF and GIF packets (target `ee-dvp`) | Linux | `ee`: `bin/ee-as`, `ee-ld`, `ee-ar`, `ee-nm`, `ee-objcopy`, `ee-objdump`, `ee-ranlib`, `ee-readelf`, `ee-size`, `ee-strings`, `ee-strip`, `ee-addr2line`, `ee-c++filt`; `ee/bin/{as,ld,ar,nm,ranlib,strip}`; `ee/lib/ldscripts`. `ee-dvp`: `bin/ee-dvp-as`, `ee-dvp-gasp` |
| `gas-2.10-001003-1` | GNU assembler 2.10-ee-001003-1 of the 2.96-ee-001003-1 tool chain | Linux | `bin/ee-as`, `ee/bin/as` |
| `gas-2.12-030926` | GNU assembler 2.12-ee-030926 of the 3.2-ee-030926 tool chain | Linux | `bin/ee-as`, `ee/bin/as` |
| `gas-2.12-040921` | GNU assembler 2.12-ee-040921 of the 3.2-ee-040921 tool chain | Linux | `bin/ee-as`, `ee/bin/as` |

SN Systems' assembler and linker are separate programs, written from scratch, in their own
repositories: [ps2eeas](https://github.com/Joseph-DiGiovanni/ps2eeas) and
[ps2ld](https://github.com/Joseph-DiGiovanni/ps2ld).

`gas-990721` and `gas-991111` do not pad short loops with nops; the later ones do. The two `-01`
assemblers print the same `--version`. `gas-991111-01-noswap` tests
`prev_pinfo && INSN_SYNC` before moving an instruction into a delay slot, so it never moves
one. `gas-991111-01` is that branch plus one commit, which fixes the test to
`prev_pinfo & INSN_SYNC`. `addiu $2,$2,1; j $31` assembles to `jr $31; addiu` with
`gas-991111-01` and to `addiu; jr $31; nop` with `gas-991111-01-noswap`.

Programs for Windows hosts get `.exe` names. `make install` also installs the usual binutils
libraries and headers (`lib/libbfd.a`, `lib/libopcodes.a`, `lib/libiberty.a`, `include/`) and
manual pages; the branches with `ee-as`, other than the two of 2.12, also install `bin/ee-gasp`.

The linker's emulation is `elf32l5900`. Its default script puts the text at `0xa0020000` and
searches `PREFIX/ee/lib`.

### I/O processor

| Branch | Release | Host | Installs |
|---|---|---|---|
| `iop-binutils-2.9.1` | GNU binutils 2.9.1 for `mipsel-scei-elfl` | Linux | `bin/iop-elf-as`, `iop-elf-ld`, `iop-elf-ar`, `iop-elf-nm`, `iop-elf-objcopy`, `iop-elf-objdump`, `iop-elf-ranlib`, `iop-elf-size`, `iop-elf-strings`, `iop-elf-strip`, `iop-elf-addr2line`, `iop-elf-c++filt`, `iop-elf-gasp` |

### Related repositories

The compilers that go with these programs are in
[ps2-gcc](https://github.com/Joseph-DiGiovanni/ps2-gcc), and the programs that make IOP modules
(IRX files) in [iop-tools](https://github.com/Joseph-DiGiovanni/iop-tools).

### How the branches relate

Each box is a run of commits; a box named after a branch ends at its tip and names the
release it builds.

```mermaid
flowchart TD
  import["<b>master</b><br>binutils import<br>1999-05-03"]
  host["build with current<br>host compilers"]
  iop["<b>iop-binutils-2.9.1</b><br>2.9.1 for the IOP"]
  n72["<b>gas-990721</b><br>R5900 and VR5400<br>2.9-ee-990721"]
  n11["<b>gas-991111</b><br>2.9-ee-991111"]
  loops["reorder mode,<br>short loops"]
  t210["trunk<br>2000-10-30"]
  g210["<b>gas-2.10-001003-1</b><br>2.10-ee-001003-1"]
  t212["trunk<br>2002-03-17"]
  g03["<b>gas-2.12-030926</b><br>2.12-ee-030926"]
  g04["<b>gas-2.12-040921</b><br>2.12-ee-040921"]
  b["<b>gas-991111b</b><br>2.9-ee-991111b"]
  ns["<b>gas-991111-01-noswap</b><br>2.9-ee-991111-01"]
  o1["<b>gas-991111-01</b><br>2.9-ee-991111-01 for the DTL-S13010"]
  bu["<b>binutils-991111-01</b><br>DVP assembler, linker<br>and binary utilities"]
  import --> host
  host --> iop
  host --> n72
  n72 --> n11
  n11 --> loops
  loops --> b
  loops --> ns
  ns --> o1
  o1 --> bu
  import --> t210
  t210 --> g210
  t210 --> t212
  t212 --> g03
  g03 --> g04
```

- The first three commits, shared by the branches forked in 1999, make the 1999-05-03 import build
  with current host compilers.
- `gas-990721` adds the `ee` target, the R5900 (MMI and VU0 macro instructions) and the VR5400,
  settles a few public changes of early 1999, and has the first tests.
- `gas-991111` continues `gas-990721` with its version, other encodings of three instructions,
  `trunc.w.s` as `cvt.w.s`, and three macro fixes.
- `gas-991111b` and the `-01` branches continue `gas-991111` with two commits they share, the
  interlocks in reorder mode and the padding of short loops.
- `gas-991111b` then adds Windows hosts, `--enable-win32-compat`, `pmthi`/`pmtlo` without an
  operand, its version, other shift counts, a public change to the range check of fixups, and the
  assembler version in stabs.
- `gas-991111-01-noswap` adds the version of `ee-gasp`. `gas-991111-01` is that branch plus the
  fixed delay-slot test.
- `binutils-991111-01` continues `gas-991111-01`. It adds the DVP (the vector units and the packets
  that feed them) with its assembler, starting from Doug Evans' port, which the history of `master`
  has until 1999-02-15. Then it adds the R5900 emulation of the linker and R5900 and VU0
  disassembly, and takes back public changes of March and April 1999 that the release does not
  have; `readelf` is that of 1999-03-10.
- `gas-2.10-001003-1` starts from the trunk of 2000-10-30 (`d8374dcd8`) and `gas-2.12-030926` from
  that of 2002-03-17 (`444269101`). They add the same R5900, VU0 and VR5400 support in the form of
  their sources, and tests. `gas-2.12-040921` continues `gas-2.12-030926`.
- `iop-binutils-2.9.1` replaces the import by the sources of GNU's own release,
  [`binutils-2.9.1.tar.gz`](https://ftp.gnu.org/gnu/binutils/binutils-2.9.1.tar.gz) of 1998, which
  has no tag in the public repository. It keeps the changes for current compilers and tools, names
  the programs `iop-elf-*`, and does not load `.reginfo` for `mipsel-scei-elfl`.

## Differences from the original programs

The branches are compared with the original programs on random and damaged input: the objects,
messages and listings are the same, except that:

- Where an original crashes, stops with an internal error, or gives what depends on memory that it has
  not set or that lies outside its tables and strings, a branch does not do the same. The assemblers of
  1999 stop with an internal error at macros made of instructions the selected CPU lacks, and
  2.12-ee-030926 at `lqc2` and `sqc2` of an address beyond 16 bits. The `gp` value in ELF64 and N32
  objects is random in the originals.
- `iop-elf-as` can differ on characters outside ASCII that are not in strings or comments, which the
  original looks up in front of its tables.

## Requirements

- GCC (any current version) able to build 32-bit x86 programs: `gcc -m32` with 32-bit C
  library development files.
- flex, bison and m4 on `PATH`.
- For Windows programs: the MinGW-w64 cross tools for i686 (`i686-w64-mingw32-gcc`, `-ar`,
  `-ranlib`, ...) on `PATH`. The programs run on Windows, or on Linux under a Win32 loader
  such as [wibo](https://github.com/decompals/wibo) or Wine.

Native Language Support is off unless `--enable-nls` is given.

## Building

`PREFIX` is where `make install` puts the programs; it must be an absolute path.

### `gas-991111b`

Windows programs, as the originals were (a Canadian cross: built on Linux, running on
Windows, assembling for the EE):

```sh
git clone -b gas-991111b https://github.com/Joseph-DiGiovanni/ps2-binutils.git src
mkdir build && cd build
../src/configure --build=i686-pc-linux-gnu --host=i686-w64-mingw32 --target=ee --prefix=PREFIX
make
make install
```

Native Linux programs that behave like the Windows ones (Windows structure layout, libiberty's
obstack and getopt, Win32 text mode for the files read and written: CR LF line ends, ^Z as end
of file). This needs the C library's `fopencookie` (glibc):

```sh
CC="gcc -m32" ../src/configure --host=i686-pc-linux-gnu --target=ee --enable-win32-compat --prefix=PREFIX
```

### The other assemblers

Native Linux programs. For `gas-991111-01`, and likewise for the others:

```sh
git clone -b gas-991111-01 https://github.com/Joseph-DiGiovanni/ps2-binutils.git src
mkdir build && cd build
CC="gcc -m32" ../src/configure --host=i686-pc-linux-gnu --target=ee --prefix=PREFIX
make
make install
```

### `binutils-991111-01`

Native Linux programs. The branch includes the assembler of `gas-991111-01`, and has two targets,
each with a build directory of its own:

```sh
git clone -b binutils-991111-01 https://github.com/Joseph-DiGiovanni/ps2-binutils.git src
for target in ee-dvp ee; do
  mkdir build-$target && cd build-$target
  CC="gcc -m32" ../src/configure --host=i686-pc-linux-gnu --target=$target --prefix=PREFIX
  make
  make install
  cd ..
done
```

Both install `lib/libbfd.a`, `lib/libopcodes.a`, `lib/libiberty.a` and `include/bfd.h`; `ee` comes
last so that its own stay.

### `iop-binutils-2.9.1`

```sh
git clone -b iop-binutils-2.9.1 https://github.com/Joseph-DiGiovanni/ps2-binutils.git src
mkdir build && cd build
CC="gcc -m32" ../src/configure --host=i686-pc-linux-gnu --target=mipsel-scei-elfl --prefix=PREFIX
make MAKEINFO=true
make install MAKEINFO=true
```

## Tests

Each EE branch has DejaGnu tests in `gas/testsuite/gas/ee/`. With DejaGnu installed, run them
from the `gas` directory of the build:

```sh
make check RUNTESTFLAGS=ee.exp
```

`binutils-991111-01` has more under the same name for the `ld` and `binutils` directories, and
tests of the `ee-dvp` target in `gas/testsuite/gas/dvp/`: `RUNTESTFLAGS=dvp.exp`. The tests of
`iop-binutils-2.9.1` are for the `gas` and `ld` directories: `RUNTESTFLAGS=iop.exp`.

To test a Windows program from Linux, name a script that runs it:
`RUNTESTFLAGS="ee.exp AS=/path/to/script"`.

## Licence

GNU binutils is free software, distributed under the GNU General Public License, version 2 or
later ([COPYING](COPYING)); its libraries under the GNU Library General Public License
([COPYING.LIB](COPYING.LIB)). Both files are copied from the `master` branch.
