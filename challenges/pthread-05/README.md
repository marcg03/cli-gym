# Answer: Replace a thread-unsafe function

```c
char *save;
for (char *w = strtok_r(line, " ", &save); w; w = strtok_r(NULL, " ", &save))
```

- Some old C functions keep state in a hidden static buffer, so two threads
  mix each other's results: `strtok`, `localtime`, `gmtime`, `ctime`, `rand`,
  `strerror`, `readdir`, `getpwnam`. The `_r` versions take that state as an
  argument (`localtime_r`, `rand_r`, `strerror_r`).
- `man 7 attributes` (glibc) marks each function MT-Safe or MT-Unsafe.
- POSIX.

**Remember:** `_r` functions are the thread-safe ones.
