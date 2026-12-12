# Answer: Keep going past bad values

```sh
jq -r '.[] | try (.raw | fromjson | .v) catch "bad"' batch.json > out.txt
```

- An error stops jq for that input. `try EXPR catch VALUE` replaces it;
  `EXPR?` just drops it. `fromjson`/`tojson` convert between strings and JSON.

**Remember:** `try ... catch`, `?`, `fromjson`.
