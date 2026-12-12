# Answer: Find files by name

```sh
fd util > out.txt
```

- `fd PATTERN [PATH]`: the pattern is a regex matched against the file name,
  case-insensitive while it's all lowercase. Like rg, fd skips hidden and
  ignored files.

**Remember:** `fd pattern [path]`.
