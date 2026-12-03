# Threads and clone

## thread-process
Thread vs process?
---
Threads of one process share memory, open files and signal handlers; each has
its own stack, registers and thread ID. Processes share nothing by default.

## pid-tid (medium)
On Linux, what are PID, TID and TGID?
---
Every task (thread) has a TID. The PID that `getpid()` returns is the thread
group ID, the main thread's TID. In `ps -T` the SPID column is the TID.

## vfork (medium)
What is `vfork()`?
---
A fork where the child borrows the parent's memory and the parent is suspended
until the child calls exec or exits. Fast, but the child may do almost nothing.
`posix_spawn` uses it, or `CLONE_VFORK`.

## clone-flags (hard)
Which `clone()` flags make a thread?
---
`CLONE_VM` (memory), `CLONE_FS` (cwd, umask), `CLONE_FILES` (fd table),
`CLONE_SIGHAND` (handlers), `CLONE_THREAD` (same thread group). Without them it
is a new process.

## signal-thread (hard)
A signal sent to a multithreaded process goes to which thread?
---
Any one thread that doesn't block it. A signal from a fault (SIGSEGV) goes to the
faulting thread; `pthread_kill`/`tgkill` target one thread.
