# Answer: Print a 256-color escape

```sh
printf '\e[38;5;208mnix\e[0m\n'
```

- `ESC[38;5;Nm` sets the foreground to color N of 256 (48 instead of 38 for
  the background); `ESC[0m` (or `ESC[m`) resets every attribute.
- Colors 0 to 15 are the 16 basic ones, 16 to 231 a 6x6x6 color cube, 232 to
  255 a gray ramp.

**Remember:** `\e[38;5;Nm` foreground, `\e[48;5;Nm` background.
