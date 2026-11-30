# Answer: Change the case of a value

```sh
while read -r n; do echo "${n^}"; done < names.txt > out.txt
```

- `${var^}` uppercases the first letter, `${var^^}` all letters.
- `${var,}` and `${var,,}` lowercase.

**Remember:** `^` up, `,` down; doubled for all.
