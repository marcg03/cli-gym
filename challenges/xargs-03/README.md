# Answer: Put each line inside a command

```sh
xargs -I {} echo 'Dear {},' < names.txt > out.txt
```

- `-I {}` runs the command once per input line, with `{}` replaced by the line,
  wherever it is.
- Any marker works: `-I NAME` then `echo Dear NAME,`.

**Remember:** `xargs -I {} cmd ... {} ...` places each line.
