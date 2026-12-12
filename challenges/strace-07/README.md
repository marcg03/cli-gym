# Answer: Test how a program handles a full disk

```sh
strace -o /dev/null -e inject=write:error=ENOSPC:when=1 ./store 2> out.txt
```

- `-e inject=SYSCALL:error=ERRNO` makes calls fail without running them;
  `when=N` picks the Nth call, `when=2+` from the 2nd on. Great for testing
  error paths. `-o /dev/null` keeps strace's own output apart.

**Remember:** `strace -e inject=write:error=ENOSPC:when=1`.
