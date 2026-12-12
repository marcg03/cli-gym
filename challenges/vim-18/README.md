# Answer: Change inside quotes

Type `ci"`, `prod`, Esc, then `:wq` Enter: 12 keys. `ZZ` saves and quits in 2.

- `ci"` deletes the text between the quotes and leaves you in insert mode. On the
  line, the cursor may also be before the first quote.
- `c` takes any text object: `ciw` a word, `ci(` inside parentheses, `cit` inside
  a tag. With `a` instead of `i`, the quotes or brackets go too: `ca"`.
- `d` and `y` take the same objects: `di"`, `yi(`.

**Remember:** ci" changes inside the quotes, ca" takes the quotes too.
