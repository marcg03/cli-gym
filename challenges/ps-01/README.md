# Answer: Find a process by its command line

```sh
pgrep -f 'worker 4343' > out.txt
```

- `pgrep NAME` matches the process name; `-f` matches the whole command line,
  `-x` the exact name, `-a` prints the command too, `-u user` filters by owner.

**Remember:** `pgrep -f 'cmd line'`, `-a`, `-x`.
