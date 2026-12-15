# Answer: Find which worker thread crashed

```sh
gdb ./pool core        # info threads  (* = the thread that got the signal)
                       # thread N, bt, frame of worker(), p w->id
```

- The kernel sends a fault signal (SIGSEGV, SIGBUS, SIGFPE) to the thread
  that faulted, and writes that thread's registers first in the core. gdb
  starts in that thread and marks it with `*` in `info threads`.
- `thread apply all bt` shows every thread's stack; `thread N` switches.
- Threads blocked in system calls may show as `??` with recent glibc; the
  crashing thread is always unwindable from its fault.
- Why `setguardsize(0)`: glibc 2.42+ marks thread stack guard pages with
  `madvise(MADV_GUARD_INSTALL)` (Linux 6.13+) inside the stack's own mapping.
  gdb's `generate-core-file` then fails to read that mapping ("Memory read
  failed for corefile section") and the thread stacks come out empty. Cores the
  kernel writes on a real crash are not affected.

**Remember:** `info threads`: `*` marks the thread that got the signal; then `thread N`, `frame`, `p`.
