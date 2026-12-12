# Answer: Pass a number into jq

```sh
jq -r --argjson m "$(cat limit.txt)" '.[] | select(.price > $m) | .name' items.json > out.txt
```

- `--arg` always passes a *string*, and in jq every number sorts below every
  string, so `.price > $m` is never true. `--argjson` parses the value as JSON;
  or convert with `($m | tonumber)`.

**Remember:** `--argjson` for numbers; `--arg` = string.
