# Answer: Take each element of an array

```sh
jq -r '.[].name' users.json > out.txt
```

- `.[]` outputs each element; then `.name` runs on each one. `.[0]`, `.[-1]`,
  `.[1:3]` index and slice.

**Remember:** `.[]` iterates.
