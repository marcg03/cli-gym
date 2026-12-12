# Answer: See which files a program opens

```sh
strace -e trace=openat ./orbit 2>&1 | grep -o '"/etc/orbit[^"]*"' | tr -d '"' > out.txt
```

- strace prints every system call with its arguments and result: here
  `openat(..., "/etc/orbit/...", O_RDONLY) = -1 ENOENT`. `-e trace=` limits it:
  `openat`, `execve`, `%file`, `%network`.

**Remember:** `strace -e trace=openat cmd`.
