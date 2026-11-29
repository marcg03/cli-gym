# Answer: Replace only the nth match

```sh
sed 's/,/;/2' scores.csv > out.txt
```

- A number as the flag replaces only that match: `2` is the second one on each line.
- `2g` would replace the second and every one after it.

**Remember:** `s/old/new/N` replaces the Nth match.
