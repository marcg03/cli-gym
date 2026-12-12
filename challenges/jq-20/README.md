# Answer: Filter with a regex

```sh
jq -r '.[] | select(.email | test("@corp\\.example$"; "i")) | .name' users.json > out.txt
```

- `test(re; flags)` is true if the regex matches; `"i"` ignores case, `"x"`
  allows spaces. `match`, `capture`, `scan`, `sub`, `gsub` take the same.

**Remember:** `test("re"; "i")`.
