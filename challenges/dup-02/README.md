# Answer: See the dup2 behind a redirection

```sh
strace -f -e trace=openat,dup2 bash -c 'ls /nope 2>&1 >/dev/null; true'
# dup2(1, 2)                      2>&1: 2 now points where 1 does (the terminal)
# openat(..., "/dev/null", ...) = 3
# dup2(3, 1)                      >/dev/null: 1 now points at /dev/null
```

- `dup2(old, new)` makes `new` a copy of `old`, closing `new` first. Every
  `n>&m` is one dup2, done in the child between fork and exec.
- So the error still reaches the terminal: fd 2 was copied before fd 1 moved.
- POSIX: dup, dup2. Linux also has dup3 (with O_CLOEXEC).

**Remember:** `n>&m` is `dup2(m, n)`.
