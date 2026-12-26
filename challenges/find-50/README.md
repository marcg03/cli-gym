# Answer: All the names run together

```sh
find docs -type f -printf '%f\n' > out.txt
```

- `-print` ends each path with a newline; `-printf` prints your format and
  nothing else.
- Use `\0` at the end instead to feed `xargs -0`.

**Remember:** end every `-printf` format with `\n`.
