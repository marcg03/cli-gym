# Answer: Change the case of a value

```sh
name=ana
echo "${name^}" > out.txt
```

- `${var^}` uppercases the first letter, `${var^^}` all letters.
- `${var,}` and `${var,,}` lowercase.

**Remember:** `^` up, `,` down; doubled for all.
