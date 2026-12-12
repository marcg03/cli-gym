# Answer: Print in color with tput

```sh
echo "$(tput setaf 2)ok$(tput sgr0)"
```

- `setaf N` (set ANSI foreground) prints the terminal's own sequence for color
  N: 0 black, 1 red, 2 green, 3 yellow, 4 blue, 5 magenta, 6 cyan, 7 white.
  `setab` sets the background.
- `sgr0` turns every attribute off. tput looks the sequences up in terminfo, so
  the script works on any terminal.

**Remember:** `tput setaf 2` ... `tput sgr0`.
