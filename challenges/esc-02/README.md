# Answer: Print a 24-bit color escape

```sh
printf '\e[38;2;255;128;0mok\e[0m\n'
```

- `ESC[38;2;R;G;Bm` sets a 24-bit foreground color, `48;2` the background.
- Only terminals that do truecolor show it exactly (they set
  `COLORTERM=truecolor`); others pick the nearest color or ignore it.

**Remember:** `\e[38;2;R;G;Bm`.
