# Answer: Run normal keys on every line

Type `:%norm A;` Enter, then `:wq` Enter: 14 keys.

- `:norm` runs normal-mode keys on each line of the range, as if you typed them
  there. `%` is every line.
- With `:g` it runs on the matching lines: `:g/let/norm A;`.

**Remember:** :%norm plus keys, on every line.
