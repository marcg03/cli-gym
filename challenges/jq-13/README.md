# Answer: Export as CSV

```sh
jq -r '.[] | [.name, .age, .role] | @csv' users.json > out.txt
```

- `@csv` and `@tsv` turn an array into a quoted line; need `-r`. Other formats:
  `@json`, `@base64`, `@uri`, `@sh`.

**Remember:** `[...] | @csv` with `-r`.
