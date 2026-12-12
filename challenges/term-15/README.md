# Answer: The terminal shows garbage

```sh
reset
```

- The file happened to contain `ESC ( 0`, which switches the terminal's
  character set to DEC line drawing, so `q` shows as a line. Output bytes are
  commands to the emulator, even from `cat`.
- `reset` sends the terminal's reset strings (character set, modes, colors)
  and does `stty sane`; `printf '\e(B'` alone restores the character set.
  Use `less` or `xxd` for files that may be binary.

**Remember:** garbage on screen: `reset`.
