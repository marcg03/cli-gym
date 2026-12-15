# Answer: Run btop on a plain terminal

```sh
btop -t
```

- `-t` / `--tty` forces tty mode: 16 colors, ASCII-like graphs, for the
  Linux console or a poor terminal. btop picks it by itself on a real
  console (`/dev/tty1`...). `--no-tty` forces it off.
- `-l` / `--low-color` keeps the normal look with 256 colors only.

**Remember:** `btop -t` tty mode, `-l` 256 colors.
