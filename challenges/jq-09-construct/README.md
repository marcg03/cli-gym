# Answer: Build new objects

```sh
jq -c '.[] | {name, team_count: (.teams | length)}' users.json > out.txt
```

- `{name}` is short for `{name: .name}`. Wrap computed values in parentheses.

**Remember:** `{a, b: expr}`.
