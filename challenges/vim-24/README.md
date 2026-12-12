# Answer: Insert on several lines

Type Ctrl-V, `3j`, `I`, `# `, Esc, then `:wq` Enter: 11 keys.

- Ctrl-V starts a visual block: a rectangle that grows with the motions, here
  four lines down the first column.
- `I` inserts before the block on its first line. The text appears on every line
  of the block when you press Esc.
- `A` appends after the block instead, and `$` makes the block reach every line
  end, even uneven ones.

**Remember:** Ctrl-V, select the lines, I, type, Esc.
