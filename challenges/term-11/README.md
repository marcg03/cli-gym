# Answer: Typing is invisible

```sh
stty sane       # typed blind; or: reset
```

- The program turned echo off (to read a password, or to draw its own screen)
  and died before turning it back on. The setting belongs to the terminal, so
  it outlives the program.
- `stty sane` restores echo and every other flag; `stty echo` only the echo.
  If Enter does nothing, end the line with Ctrl-J.

**Remember:** invisible typing: `stty sane` or `reset`.
