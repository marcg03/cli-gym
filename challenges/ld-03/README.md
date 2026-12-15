# Answer: Fix a preloaded hook that never runs

```sh
nm -D stamp | grep ' U '        # stamp calls clock_gettime, not time
# in fake.c, also define:
int clock_gettime(clockid_t id, struct timespec *ts) {
    ts->tv_sec = 946684800; ts->tv_nsec = 0; return 0;
}
```

- Interposition works per symbol: only calls that go through the dynamic
  linker to an exported name can be replaced. `nm -D prog` (`U` lines) or
  `ltrace` shows which names a program really calls.
- Calls you can't catch this way: a statically linked program (no loader at
  all), calls inside a library to its own functions (bound at link time),
  inlined code, raw `syscall()`, and the vDSO's fast path when nothing
  imports the libc wrapper.
- The loader ignores `LD_PRELOAD` paths with slashes for setuid programs
  (secure-execution mode, `AT_SECURE`).

**Remember:** A preload only catches functions the program really imports: check with `nm -D` / `ltrace`.
