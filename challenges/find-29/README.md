# Answer: Find files that someone may run

```sh
find bin -type f -perm /111 > out.txt
```

- `-perm /111`: at least one of the bits is set. `-perm -111`: all of them
  (only `all` here). `-perm 755`: exactly this mode.
- `-executable` asks the kernel (access(2)) whether *you* may run it: for
  root, any x bit is enough, so it matches the same files here; for another
  user it depends on who owns the file.

**Remember:** `-perm /mode`: any of these bits.
