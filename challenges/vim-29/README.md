# Answer: Sort lines

Type `:sort` Enter, then `:wq` Enter: 10 keys.

- `:sort` sorts the range, every line by default. `:sort n` sorts by number,
  `:sort u` drops duplicates, `:sort!` reverses.
- `:%!sort` does it with the shell's sort: `!` filters lines through any command.

**Remember:** :sort, :sort n, :sort u.
