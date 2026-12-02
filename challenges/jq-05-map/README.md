# Answer: Build a new array

```sh
jq -c 'map(.email)' users.json > out.txt
```

- `map(f)` is `[.[] | f]`. `-c` prints compact JSON on one line.

**Remember:** `map(f)` = `[.[] | f]`; `-c` compact.
