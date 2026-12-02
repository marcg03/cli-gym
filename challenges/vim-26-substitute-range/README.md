# Answer: Substitute on some lines

Type `:2,4s/old/new/` Enter, then `:wq` Enter: 19 keys.

- A range before an ex command limits it to those lines: `:2,4`, `:.,$` from
  here to the end, `:'<,'>` the visual selection.
- Select lines with `V` and press `:` to get `:'<,'>` typed for you.

**Remember:** :2,4s/old/new/ for lines 2 to 4.
