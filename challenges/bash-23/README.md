# Answer: Handle a glob that matches nothing

```sh
shopt -s nullglob
for f in incoming/*.csv; do ...
```

- A glob that matches nothing stays as the literal text `incoming/*.csv`, so the
  loop runs once. `nullglob` makes it expand to nothing; `failglob` makes it an
  error.

**Remember:** unmatched globs stay literal; `shopt -s nullglob`.
