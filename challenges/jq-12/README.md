# Answer: Group and count

```sh
jq -c 'group_by(.role)[] | {role: .[0].role, count: length}' users.json > out.txt
```

- `group_by(f)` sorts and splits into arrays with the same `f`. Also
  `sort_by(f)`, `unique_by(f)`, `min_by`, `max_by`.

**Remember:** `group_by`, `sort_by`.
