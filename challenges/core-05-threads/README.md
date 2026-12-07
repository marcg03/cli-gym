# Answer: Backtrace every thread in a core

```sh
gdb ./pool core        # then: info threads, thread apply all bt
```

- A core holds every thread's registers, so each thread has its own stack to
  walk. `bt` shows only the current one (the thread that crashed);
  `thread apply all bt` walks them all, `info threads` lists them,
  `thread N` switches.
- A thread waiting in a library call (`main` in `pthread_join`) has libc
  frames on top: the program's own frame is the first one from `pool.c`.

**Remember:** `thread apply all bt`.
