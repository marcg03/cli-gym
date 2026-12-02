# Answer: Fill in missing values

```sh
jq -r '.[] | .email // "none"' users.json
```

- `a // b` gives `b` when `a` is `null` or `false` (careful: also for `false`).

**Remember:** `//` default for null and false.
