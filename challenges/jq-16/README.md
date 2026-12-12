# Answer: Find where a value is

```sh
jq -c 'paths | select(.[-1] == "port")' config.json > out.txt
```

- `paths` lists every path as an array of keys and indexes; `getpath(p)` reads
  one. `..` walks every value recursively.

**Remember:** `paths`, `getpath`, `..`.
