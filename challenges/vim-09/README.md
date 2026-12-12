# Answer: Go to a line

Type `17G`, `dd`, then `:wq` Enter: 9 keys. `:17` Enter gets there too.

- A number before `G` jumps to that line; `G` alone goes to the last line and
  `gg` to the first.
- `vim +17 file` opens a file at line 17.
- Ctrl-G shows which line you are on, and `:set number` numbers the lines.

**Remember:** 17G or :17, gg top, G bottom.
