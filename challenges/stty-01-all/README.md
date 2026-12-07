# Answer: Read all terminal settings

```sh
stty -a             # werase = ^T;
echo '^T' > out.txt
```

- `stty -a` prints every setting of the terminal on stdin: speed, size, the
  special keys (`intr = ^C; ... werase = ^T`) and the flags, a `-` in front
  meaning off.
- `^T` is caret notation for Ctrl-T. Plain `stty` shows only what differs from
  the defaults.

**Remember:** `stty -a` shows every setting and special key.
