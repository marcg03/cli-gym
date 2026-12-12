# Answer: Ask terminfo for the width

```sh
tput cols > out.txt
```

- `tput cols` and `tput lines` ask the terminal for its current size, and fall
  back to the terminfo entry's defaults (80x24) when there is no terminal.
- Scripts use them to fit output to the window.

**Remember:** `tput cols`, `tput lines`.
