# Answer: Change values at every depth

```sh
jq -c 'walk(if type == "number" then . * 2 else . end)' data.json > out.txt
jq -c '(.. | numbers) |= . * 2' data.json
```

- `walk(f)` applies f to every value, bottom up. `..` with a type filter
  (`numbers`, `strings`, `objects`) and `|=` does the same.

**Remember:** `walk(f)`; `(.. | numbers) |= f`.
