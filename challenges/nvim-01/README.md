# Answer: Comment out a line

Type `j`, `gcc`, then `:wq` Enter: 8 keys.

- Neovim comments natively since 0.10: `gcc` toggles a comment on the current
  line, in the comment style of the file type (`#` for shell, `//` for C).
- `gc` takes a motion or a selection: `gcip` a paragraph, `gc3j` four lines, `V`
  then `gc`.
- Plain vim doesn't have it without a plugin.

**Remember:** gcc toggles the line, gc + motion the rest.
