# ee-binutils

Assemblers for the PlayStation 2 Emotion Engine (MIPS R5900, target `ee`), as shipped with the
console's development tools in 1999–2001, built from GNU binutils.

This branch holds only this file and the licence. Each of the other branches builds one
release, forked from the public binutils sources of 1999-05-03, and builds the way binutils
of that time did: `configure`, `make`, `make install` from a separate build directory.

The fork point is sourceware commit `5b64ad42d3`, which joins the 1999-05-03 binutils import
(`252b5132c7`, tag `binu_ss_19990502`) to the earlier GDB and Cygnus history, so `git log`
reaches back to 1988. That commit also carries GDB's `gdb`, `mmalloc`, `readline` and `sim`
directories; the first commit of each branch removes them, leaving exactly the binutils import.
`master` points at the fork point.

## Branches

| Branch | Program | Host | Installs |
|---|---|---|---|
| `gas-991111b` | GNU assembler 2.9-ee-991111b | Windows (or Linux, `--enable-win32-compat`) | `bin/ee-as`, `ee/bin/as` |
| `gas-991111-01` | GNU assembler 2.9-ee-991111 of the 2.9-ee-991111-01 tool chain, the build that moves instructions into branch delay slots | Linux | `bin/ee-as`, `ee/bin/as` |
| `gas-991111-01-noswap` | the same assembler built from its released source, which never moves an instruction into a delay slot | Linux | `bin/ee-as`, `ee/bin/as` |
| `ps2eeas` | SN Systems' assembler ps2eeas 1.9.25.758 | Windows (or Linux, `--enable-win32-compat`) | `bin/ps2eeas` |

The two `-01` assemblers print the same `--version`. The released source tests
`prev_pinfo && INSN_SYNC` before moving an instruction into a delay slot, so
`gas-991111-01-noswap` never moves one. `gas-991111-01` is that branch plus two commits: the
test fixed to `prev_pinfo & INSN_SYNC`, and loads allowed into delay slots. `addiu $2,$2,1;
j $31` assembles to `jr $31; addiu` with `gas-991111-01` and to `addiu; jr $31; nop` with
`gas-991111-01-noswap`.

Programs for Windows hosts get `.exe` names. `make install` also installs the usual binutils
libraries and headers (`lib/libbfd.a`, `lib/libopcodes.a`, `lib/libiberty.a`, `include/`);
the GNU assembler branches also install `bin/ee-gasp` and the `ee-as` manual page.

### How the branches relate

Each box is a run of commits; a box named after a branch ends at its tip and names the
release it builds.

```mermaid
flowchart TD
  import["<b>master</b><br>binutils import<br>1999-05-03"]
  r5900["R5900 and VR5400"]
  win["Windows hosts"]
  b["<b>gas-991111b</b><br>2.9-ee-991111b"]
  ps["<b>ps2eeas</b><br>ps2eeas 1.9.25.758"]
  ns["<b>gas-991111-01-noswap</b><br>2.9-ee-991111-01 source"]
  o1["<b>gas-991111-01</b><br>2.9-ee-991111-01"]
  import --> r5900
  r5900 --> win
  r5900 --> ns
  win --> b
  win --> ps
  ns --> o1
```

- The first 13 commits, shared by every branch, add the R5900 (MMI, VU0 macro
  instructions, short-loop padding) and the VR5400 to the 1999-05-03 import.
- `gas-991111b` and `ps2eeas` then share 5 commits: Windows hosts, `--enable-win32-compat`,
  and `pmthi`/`pmtlo` without an operand. `gas-991111b` adds its version, shift counts and
  tests; `ps2eeas` adds SN's assembler.
- `gas-991111-01-noswap` adds shift counts and tests. `gas-991111-01` is that branch plus
  the fixed delay-slot test and loads in delay slots.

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

### `gas-991111b` and `ps2eeas`

Windows programs, as the originals were (a Canadian cross: built on Linux, running on
Windows, assembling for the EE):

```sh
git clone -b gas-991111b https://github.com/Joseph-DiGiovanni/ee-binutils.git src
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

For `ps2eeas`, clone `-b ps2eeas`. `--with-short-loop=N` pads short loops to `N` instructions
instead of 6.

### `gas-991111-01` and `gas-991111-01-noswap`

Native Linux programs:

```sh
git clone -b gas-991111-01 https://github.com/Joseph-DiGiovanni/ee-binutils.git src
mkdir build && cd build
CC="gcc -m32" ../src/configure --host=i686-pc-linux-gnu --target=ee --prefix=PREFIX
make
make install
```

For the other one, clone `-b gas-991111-01-noswap`.

## Tests

Each branch has DejaGnu tests: `gas/testsuite/gas/ee/` on the GNU assembler branches,
`gas/testsuite/gas/ps2eeas/` on `ps2eeas`. With DejaGnu installed, run them from the `gas`
directory of the build:

```sh
make check RUNTESTFLAGS=ee.exp      # GNU assembler branches
make check                          # ps2eeas (runs ps2eeas.exp)
```

The `ps2eeas` tests follow the `--with-short-loop` setting of the build. To test a Windows
program from Linux, name a script that runs it: `RUNTESTFLAGS="ee.exp AS=/path/to/script"`
(`ps2eeas.exp` for `ps2eeas`).

## Licence

GNU binutils is free software, distributed under the GNU General Public License, version 2 or
later ([COPYING](COPYING)); its libraries under the GNU Library General Public License
([COPYING.LIB](COPYING.LIB)). Both files are copied from the `master` branch.
