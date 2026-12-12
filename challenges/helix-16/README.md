# Answer: Filter through a command

Type `%` to select everything, `|`, `sort`, Enter, then `:wq` Enter: 11 keys.

- `|` pipes each selection through a shell command and replaces it with the
  output. `!` inserts a command's output before the selection, Alt-`!` after it.
- With `%` the whole file goes through, like vim's `:%!sort`.

**Remember:** select, then | and a command.
