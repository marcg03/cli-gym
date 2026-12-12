# Answer: Sort by several keys

```sh
jq -r 'sort_by(.team, -.score) | .[].name' scores.json > out.txt
```

- `sort_by(a, b)` sorts by a, then b. Negating a number reverses its order;
  for strings, sort then `reverse` per group. `min_by`, `max_by`, `unique_by`
  take the same keys.

**Remember:** `sort_by(.a, -.b)`.
