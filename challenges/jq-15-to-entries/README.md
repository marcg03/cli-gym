# Answer: Turn an object into key-value pairs

```sh
jq -r '.features | to_entries[] | select(.value) | .key' config.json > out.txt
```

- `to_entries` turns `{a: 1}` into `[{key: "a", value: 1}]`;
  `from_entries` reverses it; `with_entries(f)` does both around `f`.

**Remember:** `to_entries`, `with_entries`.
