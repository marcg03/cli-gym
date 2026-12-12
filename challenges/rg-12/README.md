# Answer: Search for text that starts with a dash

```sh
rg -e --force flags.txt > out.txt      # or: rg -- --force flags.txt
```

- A pattern starting with `-` is read as an option. `-e PATTERN` (also several
  times) or `--` after the options fixes that.

**Remember:** `-e pattern` or `--`.
