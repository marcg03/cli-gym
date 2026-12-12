# Answer: Unknown terminal type

```sh
echo $TERM                        # xterm-kitty
tic -x -o ~/.terminfo xterm-kitty.ti
```

- TERM names an entry this machine's terminfo doesn't have. Compiling it into
  `~/.terminfo` fixes it for your user; `-x` keeps `Tc` (24-bit color).
- From the client in one go: `infocmp -x xterm-kitty | ssh host -- tic -x -`
  (kitty's `kitten ssh` does it for you). The quick workaround is
  `TERM=xterm-256color`, which loses kitty's extras.

**Remember:** unknown terminal type: install the entry with `tic -x`.
