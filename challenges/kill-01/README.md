# Answer: Look up signal names

```sh
kill -l 1 2 9 15 > out.txt
```

- `kill -l` lists all signals. 1 `HUP` (reload), 2 `INT` (Ctrl-C), 9 `KILL`
  (can't be caught), 15 `TERM` (the default, asks politely).
- `kill -TERM pid`, `kill -15 pid` and `kill pid` are the same.

**Remember:** `kill -l`: HUP 1, INT 2, KILL 9, TERM 15.
