# gdb and live processes

## ptrace
How does gdb control a running process?
---
Through the `ptrace` system call (kernel): `PTRACE_ATTACH`/`SEIZE` stops the
target and makes gdb its tracer; gdb then reads and writes its registers and
memory, single-steps it, and gets notified of its signals. `strace` and
`ltrace` use it too. A process can have only one tracer (`TracerPid` in
`/proc/PID/status`).

## ptrace-permission (medium)
Who may attach to a process with ptrace?
---
Kernel check (ptrace access mode `ATTACH`): same real and saved uid/gid as the
target, the target not dumpable-restricted (setuid, `prctl(PR_SET_DUMPABLE,
0)`), or `CAP_SYS_PTRACE` in the target's user namespace. Then Yama and other
LSMs may restrict further. The same check guards `/proc/PID/mem` and
`process_vm_readv`.

## strace-how (medium)
How does strace see a program's system calls, and what does it cost?
---
strace is a userspace program on top of the kernel's `ptrace`: it starts the
program as its tracee (or attaches with `-p`), then resumes it with
`PTRACE_SYSCALL`, so the kernel stops it at every system call entry and exit.
At each stop strace reads the registers (`PTRACE_GET_SYSCALL_INFO`) and the
memory the arguments point to. Two context switches per call: a program making
many small calls can run hundreds of times slower. `--seccomp-bpf` makes the
kernel stop only on the traced calls (not with `-p`).

## one-tracer (medium, react)
`strace -p PID` fails with `Operation not permitted`, even as root.
---
Something already traces it: a process has only one tracer, and the kernel
refuses a second attach with `EPERM`, capabilities or not. `TracerPid` in
`/proc/PID/status` names it (0 = none); strace prints `already being traced by
pid N`. So strace and gdb can't both attach, and a hung debugger blocks the
next one.

## setuid-traced (medium, react)
As a normal user, a setuid-root program works, but under `strace` it fails as
if it had no privileges. Why?
---
The kernel won't give a traced process more privilege at `exec` unless the
tracer could have attached to the result (`CAP_SYS_PTRACE`): the setuid and
setgid bits and file capabilities are ignored, and the program runs with your
own ids. Otherwise any user could trace, then hijack, a root process. As root,
`strace -u USER prog` runs it as USER with the setuid bit honoured.

## yama (medium, react)
`gdb -p PID`: `ptrace: Operation not permitted`, on your own process?
---
Yama's `kernel.yama.ptrace_scope`: 0 = classic rules, 1 = only an ancestor
or a holder of `CAP_SYS_PTRACE` may attach (so `gdb ./prog` works, `gdb -p` on
an unrelated process doesn't, unless you are root), 2 = only `CAP_SYS_PTRACE`,
3 = no attaching at all, not lowerable until reboot. Ubuntu and NixOS default
to 1. A program can allow one tracer with `prctl(PR_SET_PTRACER, pid)`. Kernel
side: an LSM on top of the classic ptrace check.

## breakpoints (hard)
How does a software breakpoint work?
---
gdb saves the first byte of the instruction and writes `0xCC` (`int3`) there,
through ptrace, into the running code (copy on write: other processes and the
file are untouched). The CPU traps, the kernel sends SIGTRAP, gdb restores the
byte, rewinds `rip`, steps once and puts `int3` back. Hardware breakpoints and
watchpoints use the debug registers instead.

## gdb-return-call (medium)
`return VALUE`, `finish` and `call f()` in gdb?
---
`return 1` pops the current frame at once, returning 1 to the caller without
running the rest of the function. `finish` runs the function to its end and
prints the returned value. `call f(args)` (or `print`) makes the stopped
process run `f` now, on its own stack, and restores the registers afterwards.

## proc-pid-mem (hard)
What is `/proc/PID/mem`?
---
The process's virtual memory as a file: seek to an address, read or write.
Unmapped addresses fail with EIO. Writes work even on read-only code pages:
the kernel forces them like ptrace does (copy on write), unless booted with
`proc_mem.force_override=never` or `ptrace` (6.12+). Needs ptrace access mode
`ATTACH`.

## gcore-guard-pages (hard, react)
A core made by gdb (`generate-core-file`) shows other threads' frames as `??` or zeros?
---
With glibc 2.42+ on Linux 6.13+, thread stack guard pages are made with
`madvise(MADV_GUARD_INSTALL)` inside the stack's own mapping. gdb reads
mappings through the process's memory, fails on the guard part ("Memory read
failed for corefile section") and the whole range comes out empty. Kernel
cores (a real crash) are fine; for gdb cores, threads with
`pthread_attr_setguardsize(0)` avoid it.

## python-inside (medium)
What is gdb's Python support, and where does the code run?
---
A Python interpreter built into gdb: `python CODE` and `source file.py` run
inside the gdb process, with the `gdb` module already imported. It is not a
library: `import gdb` in a normal `python3` fails. It uses the Python gdb was
built with, not your virtualenv's. All of it is userspace; gdb still reaches
the program through ptrace.

## python-missing (medium, react)
`Python scripting is not supported in this copy of GDB.`
---
gdb was built without Python (`gdb --configuration` shows `--with-python=...`
when it has it). Common for small embedded or cross-toolchain gdbs. Use a full
build: nixpkgs' `gdb` has it. Without it, pretty-printers don't load either, so
a `std::vector` shows its raw pointers.

## python-extend (medium)
Four ways to extend gdb from Python, and when to use each?
---
- `gdb.Command`: a new command, `jobs waiting`.
- `gdb.Function`: a `$f(...)` for expressions and breakpoint conditions.
- `gdb.Breakpoint` with `stop()`: code at every hit; `False` carries on.
- a pretty-printer: how `print`, `bt` and `info locals` show a type.

## python-value (medium)
What does `gdb.parse_and_eval("x")` return?
---
A `gdb.Value`: the program's `x` with its C type. `v["field"]`, `v[i]`,
`v.dereference()` and arithmetic work as in C, and a NULL pointer is false.
`int(v)` or `v.string()` (for a `char *`) turn it into a plain Python object.

## python-lazy (hard, react)
A gdb Python script saves a variable, lets the program run on, then prints the
saved value: it shows the new one.
---
A `gdb.Value` is lazy: gdb reads the memory when the value is first used, not
when you create it. Convert it at once (`int(v)`), or call `v.fetch_lazy()`.

## auto-load (medium)
Why does gdb decline to auto-load a `PROG-gdb.py` or a project's `.gdbinit`?
---
They run code as you, and may come with a program you don't trust. gdb runs
them only from `auto-load safe-path`. Trust one folder or file with
`add-auto-load-safe-path PATH` in `~/.config/gdb/gdbinit`; `set auto-load
safe-path /` trusts every one.
