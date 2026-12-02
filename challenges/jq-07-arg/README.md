# Answer: Pass a shell value into jq

```sh
jq -r --arg n "$name" '.[] | select(.name == $n) | .role' users.json
```

- `--arg NAME VALUE` sets `$NAME` as a string, `--argjson` as JSON (numbers,
  booleans). Never paste shell variables into the filter text: quoting breaks.

**Remember:** `--arg` strings, `--argjson` JSON.
