# Answer: Find the variable a program reads

```sh
ltrace ./report      # getenv("GYM_REGION_42") = nil
GYM_REGION_42=eu ./report
```

- `ltrace` shows calls into shared libraries (libc's `getenv`, `strcmp`, `fopen`...),
  where `strace` shows calls into the kernel. A variable lookup never reaches the
  kernel, so strace can't see it.
- `ltrace -e getenv` traces only that function.

**Remember:** library calls: `ltrace`; system calls: `strace`.
