# Answer: Change to the end of the line

Type `f3` to jump to the 3, `C`, `90`, Esc, then `:wq` Enter: 10 keys.

- `C` deletes from the cursor to the end of the line and starts insert mode. It
  is short for `c$`.
- `D` deletes to the end of the line and stays in normal mode.
- `f` plus a character jumps to its next occurrence on the line; `t` stops just
  before it. `;` repeats the jump.

**Remember:** f to get there, C to rewrite the rest.
