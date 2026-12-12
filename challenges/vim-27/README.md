# Answer: Delete every matching line

Type `:g/DEBUG/d` Enter, then `:wq` Enter: 15 keys.

- `:g/pattern/command` runs an ex command on every line that matches. `:v` (or
  `:g!`) runs it on every line that doesn't.
- `d` deletes, `m0` moves to the top, `normal` runs normal-mode keys.

**Remember:** :g/pat/d deletes the matches, :v/pat/d keeps only them.
