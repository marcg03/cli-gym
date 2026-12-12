# Answer: Backspace prints ^?

```sh
stty erase ^?       # caret and ?, or Ctrl-V then Backspace
```

- Backspace sends DEL (`^?`, byte 127) in foot and most emulators; some send
  BS (`^H`). The tty's `erase` character must match, or the line discipline
  takes the key as an ordinary character.
- Readline binds both keys itself, so your shell prompt worked all along.

**Remember:** `stty erase` must match what Backspace sends.
