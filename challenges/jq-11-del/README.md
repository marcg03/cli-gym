# Answer: Remove a field

```sh
jq 'del(.features)' config.json
```

- `del(path)` removes keys or array elements: `del(.[] | select(.age < 21))`.

**Remember:** `del(.path)`.
