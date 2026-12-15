# Crashes and core dumps

## segfault
What is a segmentation fault?
---
Each process has a map of its memory: which address ranges exist and whether
each may be read, written or executed (`/proc/PID/maps`). When the CPU touches
an address outside the map, or uses it the wrong way (writing to code), the
MMU raises a page fault, the kernel finds the access invalid and sends SIGSEGV
("segmentation violation", a name from old segmented memory). Default: die
and dump core.

## page-fault (medium)
Is every page fault a crash?
---
No. Most are normal: the page is mapped but not in RAM yet (first touch,
swapped out, a file not read yet, copy-on-write), and the kernel fills it in
silently. Only a fault on an address with no mapping, or with the wrong
permission, becomes SIGSEGV.

## null
Why does dereferencing NULL crash instead of reading something?
---
Address 0 and the pages around it are never mapped, on purpose, so NULL bugs
fault at once. `vm.mmap_min_addr` (usually 64 KiB) stops programs from mapping
them. A small address like 0x18 is a field of a NULL struct pointer.

## segv-codes (medium)
SEGV_MAPERR vs SEGV_ACCERR?
---
The `si_code` of a SIGSEGV. MAPERR: nothing is mapped at that address (NULL,
a wild pointer, past the stack). ACCERR: something is mapped there, but not
for that access (writing a read-only string or mmap, executing data).
gdb: `print $_siginfo`.

## fpe
What raises SIGFPE?
---
Integer division (or modulo) by zero, and `INT_MIN / -1`. Despite the name,
floating point division by zero does not trap by default: it gives inf or NaN.

## abrt
What raises SIGABRT?
---
The program itself, through `abort()`: a failed `assert`, glibc detecting heap
corruption (`free(): double free detected`), an uncaught C++ exception, a
sanitizer. The reason is printed on stderr just before.

## ill (medium)
What raises SIGILL?
---
An instruction the CPU can't run: a binary built for a newer CPU (AVX-512 on
an older one), a jump into garbage, or a deliberate trap: `__builtin_trap()`
and UBSan's trap mode emit `ud2`.

## trap (medium)
What is SIGTRAP?
---
The debugging signal: a breakpoint (`int3`) or single step. A debugger
catches it; without one, an `int3` left in the code kills the process with
"Trace/breakpoint trap (core dumped)".

## core-signals
Which signals dump core by default?
---
QUIT, ILL, TRAP, ABRT, BUS, FPE, SEGV, SYS, XCPU, XFSZ. TERM, INT, HUP, KILL
and PIPE just end the process.

## core-dumped
What does "Segmentation fault (core dumped)" mean, and who prints it?
---
The shell prints it after `wait()` says the child was killed by a signal
(SIGSEGV) and that a core was written or handed to a core handler
(`WCOREDUMP`). Without "(core dumped)", nothing was saved. Status 139.

## core-file
What is a core file?
---
A snapshot of a process when it died: its memory and every thread's
registers, in an ELF file of type CORE. Load it with the program that made it,
`gdb ./prog core`, to look at the crash later: bt, frames, variables. You
can't run or step it.

## core-elf (medium)
What is inside a core file?
---
`LOAD` segments: the dumped memory mappings (`readelf -l`). A `NOTE` segment
(`readelf -n`): `NT_PRSTATUS` per thread (registers, signal), `NT_PRPSINFO`
(command, uid), `NT_SIGINFO`, `NT_AUXV`, `NT_FILE` (which file is mapped
where), FPU registers.

## core-no-code (medium)
Why do you need the binary as well as the core?
---
By default the kernel doesn't dump the program's code or libraries (they are
on disk): only the first page of each ELF file, which holds its build ID. So
gdb needs the exact same build, and its debug info, to name functions and
lines. A different build gives wrong answers.

## rlimit-core
What decides whether a crash leaves a core file?
---
The core size limit (`ulimit -c`, RLIMIT_CORE; a soft limit of 0 means no
core), then `kernel.core_pattern` (where it goes), then whether the process
may be dumped (dumpable, folder writable, disk space).

## core-pattern
What is `kernel.core_pattern`?
---
Where the kernel puts cores. A file name, relative to the crashing process's
current folder unless absolute: `core` (default), `/var/crash/core.%e.%p`
(`%e` program, `%p` PID, `%t` time, `%s` signal, `%h` host). Starting with
`|`: a program to pipe the core to.

## core-pipe (medium)
What happens when `core_pattern` starts with `|`?
---
The kernel starts that program as root, outside the process's namespaces,
with the core on stdin and the `%` values as arguments. The core limit is
passed along, not applied (only a limit of 1 stops it). systemd-coredump,
apport and abrt work this way.

## core-uses-pid (medium)
What is `kernel.core_uses_pid`?
---
When set to 1 and the pattern has no `%p`, the kernel appends `.PID` to the
core's name: `core.4821` instead of `core`.

## coredump-filter (hard)
What is `/proc/PID/coredump_filter`?
---
A bitmask of which kinds of mappings go into the core: anonymous private (1),
anonymous shared (2), file private (4), file shared (8), ELF headers (16),
hugepages (32, 64), DAX (128, 256). Default 0x33. Inherited by children;
`madvise(MADV_DONTDUMP)` excludes one range.

## dumpable (hard)
Why does a setuid program leave no core?
---
Its memory may hold secrets of the more privileged user, so the kernel marks
it not dumpable (also after a uid change, or `prctl(PR_SET_DUMPABLE, 0)`).
`fs.suid_dumpable`: 0 never dump, 1 dump anyway (debug), 2 dump readable by
root only (systemd sets 2). Not dumpable also blocks ptrace.

## no-core-causes (medium, react)
A program crashes but no core appears. What do you check?
---
`ulimit -c` (0?); `sysctl kernel.core_pattern` (a pipe sends it to
`coredumpctl`, a relative name to the process's own current folder); can that
user write there, is the disk full, is there already a `core` it can't
overwrite; setuid or not dumpable; a service's `LimitCORE=`.

## gcore (medium)
`gcore` vs a crash core?
---
gcore (gdb's `generate-core-file`) attaches with ptrace, writes a core of a
running process and lets it go on. The kernel isn't involved: no signal, no
`ulimit -c`, no core_pattern. For hung or leaking processes.

## systemd-coredump
What does systemd-coredump do?
---
It is the pipe in `core_pattern` on systemd systems. On each crash it logs a
journal entry (fields `COREDUMP_EXE`, `COREDUMP_UNIT`, `COREDUMP_SIGNAL_NAME`,
a short stack trace) and stores the core compressed in
`/var/lib/systemd/coredump/`. Read them with `coredumpctl`.

## coredump-conf (medium)
What does `coredump.conf` control?
---
systemd-coredump's storage: `Storage=` external (default), journal or none;
`Compress=`; `ProcessSizeMax=` and `ExternalSizeMax=` (bigger cores are not
kept); `MaxUse=` and `KeepFree=` (disk use). Read on each crash: no restart.
Drop-ins in `/etc/systemd/coredump.conf.d/`.

## coredump-none (medium, react)
`coredumpctl` lists a crash with COREFILE `none`. Why?
---
The crash was logged but no core kept: `Storage=none` in `coredump.conf`,
the core was over `ProcessSizeMax=`, or the process had a core limit of 0
(journal: "Resource limits disable core dumping"; fix the unit's
`LimitCORE=`). `missing`: it was kept, then deleted (cleanup, `MaxUse=`).

## coredumpctl-cmds
The main `coredumpctl` commands?
---
`list` (one line per crash), `info` (details and stack trace), `debug` (gdb
on the core), `dump -o FILE` (write the core out). Select by PID, program
name or path; `-1` the latest, `--since`, `-r` newest first.

## debuginfod (hard)
How does gdb get debug info for a stripped distro binary?
---
By its build ID: from `/usr/lib/debug/.build-id/xx/rest.debug` (the distro's
`-debuginfo`/`-dbgsym` package), a `.gnu_debuglink` file next to it, or a
debuginfod server (`DEBUGINFOD_URLS`), which downloads it on demand.

## stack-overflow (medium, react)
A SIGSEGV whose backtrace has thousands of frames of one function?
---
A stack overflow: runaway recursion ran past the stack limit (`ulimit -s`,
8 MiB by default) into the guard page. Look at what repeats (`bt 10`,
`bt -3`), not at the innermost frame.

## core-prstatus (hard)
Where are the registers in a core file?
---
In one `NT_PRSTATUS` note per thread (in the core's `PT_NOTE` segment), the
crashing thread first. Its descriptor is `struct elf_prstatus`: siginfo,
`pr_cursig` (the signal, at offset 12), pending/held masks, pids, times (112
bytes on x86-64), then `pr_reg`, the registers in `user_regs_struct` order
(r15 ... rdi, orig_rax, rip at index 16, cs, eflags, rsp at 19).
`eu-readelf -n core` decodes it.

## nt-file (hard)
What is the `NT_FILE` note of a core?
---
The file-backed mappings when it crashed: a count, a page size, then
`(start, end, file offset in pages)` for each, then all the paths
NUL-separated in the same order. `readelf -n core` prints it; gdb's `info proc
mappings` reads it. Kernel cores use page size 4096; gdb's own cores write 1
(offsets in bytes).

## core-build-ids (hard)
How can a core tell the build ID of a binary that has since been deleted?
---
The kernel dumps the first page of every file mapping that starts with an ELF
header (`coredump_filter` bit 4, on by default), and that page holds the
binary's notes, build ID included. `eu-unstrip -n --core core` lists every
module with its build ID; `coredumpctl info` shows them too.

## build-id-tree (medium)
What is the `.build-id` folder layout?
---
`<debug dir>/.build-id/ab/cdef0123....debug` for the debug file of the build
whose ID starts with `ab`, and the same name without `.debug` as a link to the
binary. gdb (`set debug-file-directory`, default `/usr/lib/debug`), elfutils
(`--debuginfo-path`), perf and debuginfod clients all look files up that way.

## debuglink (medium)
What is `.gnu_debuglink`?
---
A section with a debug file's name and CRC, added with
`objcopy --add-gnu-debuglink=prog.debug prog`. gdb looks for that name next to
the binary, in a `.debug/` subfolder and under the debug directory. Older than
build IDs, checked by CRC instead of by ID.

## wrong-debug-file (medium, react)
gdb shows real function names and lines, yet they make no sense for the crash?
---
Debug info from a different build: a debug file loaded by hand (`symbol-file`,
`-s`) or a rebuilt binary. gdb doesn't check builds you give it explicitly, so
addresses map to the wrong functions and lines. Compare build IDs
(`eu-unstrip -n --core core` against `readelf -n file`).

## module-offset (medium)
Why turn a crash address into module + offset?
---
Libraries and PIE programs load at random bases (ASLR), so a raw address means
nothing outside that one process. Offset = address - base of the module (the
start of its mapping at file offset 0, from `info proc mappings`, `NT_FILE` or
`eu-unstrip -n --core`); `addr2line -e`, `nm` and `objdump -d` of that file
understand the offset.

## small-fault-address (medium, react)
SIGSEGV at address `0x18` or `0x40`?
---
A field read through a NULL pointer: the address is the field's offset in its
struct (`&((struct s *)0)->field`). Find the struct with a field at that
offset: `ptype/o struct s` in gdb, `pahole`, or `offsetof`.

## heap-abort (medium, react)
SIGABRT with `free(): double free detected` or `malloc(): corrupted top size`?
---
glibc's allocator (userspace) found its heap metadata broken and called
`abort()`. The core shows where it noticed (the second `free`, or a later
`malloc`), not where the damage was done. Find the cause with valgrind or
`-fsanitize=address`, which report the first free and the bad write.

## stack-protector (medium)
What does `*** stack smashing detected ***` mean?
---
`-fstack-protector` put a random canary (from the kernel's `AT_RANDOM`)
between a function's local buffers and its return address; the function
overflowed a buffer, and at return the check failed, so `__stack_chk_fail`
aborted. The culprit is the frame that called `__stack_chk_fail`. Without the
protector, the crash address is made of the overflowing data.

## optimized-out (medium, react)
gdb prints `<optimized out>` for a variable?
---
With optimization the variable lived only in a register (or not at all) and
the debug info has no location for it at that point. Not a gdb fault: read
the disassembly and registers (`info registers`, `x/i $pc`) and rebuild the
value, look in a caller's frame (`@entry` values), or debug an `-Og` build.

## eu-tools (medium)
Which elfutils tools help with crashes without gdb?
---
`eu-stack --core core -e prog` (backtrace), `eu-readelf -n core` (registers,
signal, mappings decoded), `eu-unstrip -n --core core` (modules and build IDs;
`eu-unstrip stripped debug -o full` merges files), `eu-addr2line --core core`
(addresses to lines), `eu-readelf -w` (DWARF). They take `--debuginfo-path`
and use debuginfod.
