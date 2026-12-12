# Answer: Read the terminal size

```sh
stty size > out.txt
```

- `stty size` prints `rows columns`, which the kernel keeps for each terminal
  and the terminal emulator updates when you resize the window.
- `tput lines` and `tput cols` read the same numbers.

**Remember:** `stty size` prints rows and columns.
