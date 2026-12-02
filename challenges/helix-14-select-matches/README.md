# Answer: Change every match at once

Type `%`, `s`, `tmp_`, Enter, then `c`, `cache_`, Esc, and `:wq` Enter: 19 keys.

- `s` splits the selection into one selection per match of a regex: a cursor on
  every `tmp_`. What you type next happens at every cursor.
- Select the area first: `%` is the whole file, `x` the current line.
- `,` goes back to a single cursor.

**Remember:** select the area, `s` for the matches, then edit them all at once.
