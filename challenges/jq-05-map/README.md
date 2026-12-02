# Answer: Build a new array

```sh
jq -c 'map(.email)' users.json
```

- `map(f)` is `[.[] | f]`. `-c` prints compact JSON on one line.

**Remember:** `map(f)` = `[.[] | f]`; `-c` compact.
