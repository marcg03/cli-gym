# Answer: Select inside quotes

Type `f"` and `l` to get inside the quotes, `mi"` to select their content, `c`,
`prod`, Esc, then `:wq` Enter: 16 keys.

- `mi` selects inside a pair around the cursor: `mi"`, `mi(`, `miw` a word.
  `ma` includes the pair itself.
- `f` plus a character selects up to it on the line, `t` up to just before it.

**Remember:** mi" then c, like vim's ci".
