# Answer: Run every combination

```sh
parallel -k ./build.sh ::: linux darwin ::: amd64 arm64
```

- Several `:::` groups run every combination; `{1}` `{2}` name each group.
  `:::+` pairs them line by line instead.

**Remember:** multiple `:::` = all combinations; `{1}` `{2}`.
