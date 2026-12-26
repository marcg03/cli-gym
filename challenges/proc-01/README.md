# Answer: Find process IDs by name

```sh
pgrep -x hog > out.txt
```

- `pgrep hog` prints the PIDs of every process whose name contains hog, so
  `hogwatch` and `warthog` too. `-x` wants the exact name.
- The name doesn't include the arguments, so `-x hog` also finds `hog --pen=2`.
  With `-f`, pgrep compares the whole command line instead.
- `pgrep -l` adds the name to each PID: a quick way to see what matched.

**Remember:** `pgrep -x name`: only processes with exactly that name.
