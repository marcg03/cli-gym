# Answer: Find a key at any depth

```sh
jq -r '.. | .password? // empty' config.json > out.txt
```

- `..` visits every value recursively. `.password?` doesn't fail on arrays or
  strings, and `// empty` drops the nulls. `paths(..)` and `getpath` give
  locations too.

**Remember:** `..` recursive; `.key? // empty`.
