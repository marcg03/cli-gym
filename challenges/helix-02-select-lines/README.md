# Answer: Select whole lines

Type `xxx`, `d`, then `:wq` Enter: 8 keys. `3xd` works too.

- Helix selects first, then acts. `x` selects the current line, and each more `x`
  adds the next line.
- `d` deletes the selection. Unlike vim, `dd` is not a line: with nothing
  selected, `d` deletes one character.
- `X` extends to whole lines from any selection.

**Remember:** x selects a line, x again grows it, then d.
