# ELF files and how the kernel starts a program

## elf
What is ELF?
---
The Executable and Linkable Format: the file format of programs, shared
libraries, object files (`.o`) and core dumps on Linux. One header, then
program headers (the runtime view: what to map where) and section headers
(the linker's view: `.text`, `.data`, `.symtab`...). `readelf -h` shows the
header, `file` names the kind.

## elf-types (medium)
What are the ELF types `EXEC`, `DYN`, `REL` and `CORE`?
---
`EXEC`: a program linked at fixed addresses (`-no-pie`). `DYN`: anything that
can load at any address: shared libraries, position-independent executables
(PIE, the default today) and static-pie programs. `REL`: an object file
(`.o`), not linked yet. `CORE`: a core dump. `readelf -h` shows it as `Type:`.

## segments-vs-sections (medium)
Program headers versus section headers?
---
Program headers (segments, `readelf -l`) are what the kernel and `ld.so` use
to load: `LOAD` ranges to map with their permissions, `INTERP`, `DYNAMIC`,
`NOTE`, `GNU_STACK`, `GNU_RELRO`. Section headers (`readelf -S`) are for the
linker and tools: `.text`, `.rodata`, `.data`, `.bss`, `.symtab`,
`.debug_*`. A segment holds several sections; a program runs even with its
section headers removed.

## pt-load (medium)
What does a `LOAD` program header say?
---
"Map file bytes from `p_offset`, `p_filesz` long, at address `p_vaddr`,
`p_memsz` long, with these permissions (R, W, X)". Memory past `p_filesz` is
zero-filled (`.bss`). Converting an address to a file offset:
`address - p_vaddr + p_offset` of the segment that holds it.

## bss (medium)
What is `.bss`?
---
Globals and statics with no initializer or initialized to zero. They take no
bytes in the file, only memory: the RW `LOAD` segment has `p_memsz` larger
than `p_filesz`, and the gap is mapped zero-filled when loaded (by the
kernel's ELF loader for the program, by `ld.so` for libraries). That memory
is demand-paged: it takes RAM only page by page, on first write. `size` shows
it in its bss column; `ls -l` doesn't count it.

## bss-vs-data (medium, react)
`static char a[1<<20];` becomes `static char a[1<<20] = {1};`. What happens
to the binary?
---
It grows by 1 MiB (16 KB to about 1 MiB): a non-zero initializer moves the
array from `.bss` to `.data`, whose bytes must be stored in the file. `= {0}`
stays in `.bss` (gcc's default).

## pt-interp
What is the interpreter of an ELF program?
---
The path in its `PT_INTERP` program header, like
`/lib64/ld-linux-x86-64.so.2`: the dynamic loader the kernel maps next to the
program and starts first. Static programs have none. `readelf -l` shows
"Requesting program interpreter", `patchelf --print-interpreter` prints it.

## execve-elf (medium)
What does the kernel do when you `execve` a dynamically linked program?
---
Kernel side (`fs/binfmt_elf.c`): checks the ELF header, maps the program's
`LOAD` segments, reads `PT_INTERP` and maps that loader too, sets up the stack
(argv, envp, auxiliary vector) and jumps to the loader's entry point, not the
program's. Everything after (finding libraries, relocating, calling
constructors, jumping to the program's `_start`) is `ld.so` in userspace.

## ld-so-not-kernel (medium, react)
Is the dynamic loader part of the kernel?
---
No. The kernel only maps the program and the loader named in `PT_INTERP`, then
starts the loader. `ld.so` (`ld-linux-x86-64.so.2`, part of glibc; musl's
loader is musl's libc itself) is ordinary userspace code: it loads the
`DT_NEEDED` libraries, applies relocations and runs constructors.

## enoent-interp (medium, react)
`./prog: No such file or directory`, yet `prog` exists?
---
Its interpreter doesn't: `execve` returns ENOENT for the missing `PT_INTERP`
path, and the shell reports it as if the program were missing. Typical for
binaries built on another distro run on NixOS (no `/lib64/ld-linux...`). Check
with `readelf -l` or `file`; fix with `patchelf --set-interpreter`, nix-ld or a
rebuild.

## binfmt-misc (hard)
How does the kernel run files that aren't ELF, like `#!` scripts or Windows `.exe`?
---
Through binfmt handlers (kernel): `binfmt_script` reads the `#!` line and runs
the named interpreter with the script as an argument; `binfmt_misc` lets you
register more by magic bytes or extension (`/proc/sys/fs/binfmt_misc`), e.g.
qemu-user for other CPU architectures, Wine, or Java. NixOS:
`boot.binfmt.emulatedSystems`.

## auxv (medium)
What is the auxiliary vector?
---
Key-value pairs the kernel puts on a new program's stack after argv and envp:
`AT_PHDR`/`AT_PHNUM` (where the program headers are), `AT_ENTRY`, `AT_BASE`
(where the loader is), `AT_RANDOM`, `AT_SYSINFO_EHDR` (the vDSO), `AT_SECURE`,
`AT_HWCAP`, `AT_PAGESZ`, `AT_EXECFN`. `LD_SHOW_AUXV=1 prog` prints it,
`getauxval()` reads it, `/proc/PID/auxv` holds it.

## at-secure (hard)
What is `AT_SECURE`, secure-execution mode?
---
A flag the kernel sets in the auxiliary vector when the program gains
privileges at exec (setuid, setgid, file capabilities). glibc's loader then
ignores dangerous variables: `LD_LIBRARY_PATH`, `LD_PRELOAD` with slashes,
`LD_DEBUG_OUTPUT`, `LD_AUDIT`..., so a user can't inject code into a
privileged program.

## vdso (medium)
What is `linux-vdso.so.1`?
---
A tiny shared library the kernel maps into every process (`AT_SYSINFO_EHDR`):
fast versions of `clock_gettime`, `gettimeofday`, `time`, `getcpu` that read
kernel-shared memory instead of making a system call. It has no file on disk,
so `ldd` shows it without a path.

## pie (medium)
What is a position-independent executable (PIE)?
---
A program compiled (`-fPIE`) and linked (`-pie`) to run at any address, so the
kernel can load it at a random base (ASLR). Type `DYN`, like a shared library;
`FLAGS_1: PIE` in its dynamic section. Default in modern toolchains; addresses
in `nm` are offsets from the load base.

## static-pie (hard)
What is a static-pie binary?
---
A statically linked program that is also position-independent (`-static-pie`):
no loader and no shared libraries, but type `DYN` and loaded at a random base;
its startup code relocates itself. `file` says "static-pie linked"; `ldd`
says "statically linked" (a classic static binary gets "not a dynamic
executable").

## dynamic-section (medium)
What is in the dynamic section (`readelf -d`)?
---
What `ld.so` needs at run time: `NEEDED` (libraries to load), `SONAME` (a
library's own name), `RUNPATH`/`RPATH` (where to search), the symbol and string
tables, relocation tables, `INIT_ARRAY`/`FINI_ARRAY` (constructors),
`FLAGS`/`FLAGS_1` (`BIND_NOW`, `PIE`), `VERNEED` (needed symbol versions).

## symtab-dynsym (medium)
`.symtab` versus `.dynsym`?
---
`.dynsym` holds only the symbols needed for dynamic linking (exports and
imports) and is loaded at run time; it survives `strip`. `.symtab` holds every
symbol, static functions included, for debuggers and tools; `strip` removes
it. A stripped library still names its exported functions in a backtrace; a
stripped program's own functions become `??`.

## nix-strip (hard, react)
Why do Nix-built binaries still show function names in gdb?
---
Nix's fixup phase strips with `--strip-debug` (`-S`) by default: it removes
the `.debug_*` sections but keeps `.symtab`. Most distros strip everything
(`--strip-all`/`--strip-unneeded`) and ship symbols in `-dbgsym` packages. So
on NixOS you get names but no lines; `separateDebugInfo = true` keeps the debug
info in a `debug` output.

## build-id
What is a build ID?
---
A hash (usually 20 bytes, SHA-1 style) the linker writes into a
`.note.gnu.build-id` note (`-Wl,--build-id`, on by default in most distros;
Nix's plain `gcc` doesn't add it). It names one exact build: debuggers,
`coredumpctl`, perf and debuginfod use it to match a binary or core with its
debug info. `readelf -n` or `file` shows it.

## elf-notes (hard)
How is an ELF note laid out?
---
Header of three 4-byte words: `namesz`, `descsz`, `type`; then the name
(`"GNU\0"`, `"CORE\0"`, `"LINUX\0"`), padded to 4 bytes; then the descriptor,
padded to 4 bytes. Notes live in `PT_NOTE` segments / `SHT_NOTE` sections:
the build ID (`NT_GNU_BUILD_ID`, 3), the ABI tag, the property notes (CET,
x86 ISA level), and in cores the process state.

## relocations (hard)
What is a relocation?
---
A note left by the compiler or linker: "patch this spot with the address of
symbol X (plus an offset)". `ld` resolves most of them when linking; the rest
(`readelf -r`) are applied by `ld.so` at load time, e.g. `R_X86_64_JUMP_SLOT`
(a function in the GOT/PLT), `GLOB_DAT` (a variable's address),
`RELATIVE` (a pointer that just needs the load base added).

## got-plt (hard)
What are the GOT and the PLT?
---
The Global Offset Table holds addresses filled in at run time; code reaches
library functions and variables through it, so the code pages stay shared and
read-only. The Procedure Linkage Table has one small stub per imported
function: `call puts@plt` jumps through puts's GOT slot. With lazy binding the
slot first points back into the loader, which resolves it on the first call.

## relro (hard)
What does `GNU_RELRO` (and full RELRO) do?
---
After relocating, `ld.so` makes the `GNU_RELRO` region (GOT, `.data.rel.ro`)
read-only with `mprotect`, so a memory bug can't overwrite those pointers.
Full RELRO (`-z relro -z now`) also binds every function at start, so the
PLT's GOT slots can be protected too.

## symbol-versions (hard)
What do names like `printf@GLIBC_2.2.5` mean?
---
Symbol versioning: glibc tags each exported symbol with the version that
introduced its current behaviour, and a program records the versions it
needs (`VERNEED`, `objdump -T`, `readelf -V`). `version 'GLIBC_2.38' not found`
means the program was built against a newer glibc than the one it runs on.

## dwarf (medium)
What is DWARF?
---
The debug info format in `.debug_*` sections: `.debug_info` (functions,
variables, types, their locations), `.debug_line` (address to file:line),
`.debug_frame` (unwinding), `.debug_str`. Written with `-g`; read by gdb,
`addr2line`, `readelf --debug-dump`. `.eh_frame` (unwind tables needed for C++
exceptions) is kept even in stripped binaries.

## unwinding (hard)
How does a debugger find the callers of the crashing function?
---
It unwinds the stack: for each frame it finds the return address and the
caller's stack pointer. With frame pointers (`rbp` chains) that's a linked
list walk; without them (the default with optimization) it uses the CFI unwind
tables in `.eh_frame`/`.debug_frame`. Broken tables or a smashed stack give
`??` or garbage frames.

## ei-data (medium)
Where does an ELF file say its byte order?
---
In `e_ident[EI_DATA]`, the byte at offset 5 of the header: 1 = little-endian
(ELFDATA2LSB, x86, most ARM), 2 = big-endian. `xxd -s 5 -l 1 FILE` or
`readelf -h` ("Data: 2's complement, little endian"). Every multi-byte
field after it is in that order. Offset 4 (EI_CLASS) is 1 for 32-bit, 2 for
64-bit.

## elf-byte-order (medium)
Is ELF big-endian or little-endian?
---
Neither: each file uses its target's byte order and says which in EI_DATA
(offset 5). x86, x86-64, RISC-V and almost all ARM/AArch64 Linux systems are
little-endian; s390x, SPARC, classic PowerPC and some MIPS are big-endian;
ppc64le is little. The 16 `e_ident` bytes are single bytes, so they read
the same either way; every field after them is in EI_DATA's order.

## ei-data-kernel (hard, react)
You flip EI_DATA of an x86-64 binary to 2 (big-endian). `readelf` now shows
garbage, but the program still runs. Why?
---
On x86 the kernel's `binfmt_elf` never reads EI_DATA: it checks the magic,
`e_type` and `elf_check_arch`, which only compares `e_machine`
(`EM_X86_64`) read in the CPU's own order; ld.so doesn't recheck the main
program either. A really big-endian file fails anyway: its `e_machine`
reads byte-swapped (0x3e00), so execve returns ENOEXEC ("Exec format
error") before any ld.so runs. readelf trusts EI_DATA and decodes every
field swapped. Some architectures (MIPS) also check EI_CLASS in
`elf_check_arch`.
