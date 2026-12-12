# Answer: Stop at a function and print a value

```sh
gdb -q -batch -ex 'break check' -ex run -ex 'print code' ./vault 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
```

- `break FUNC` or `break file.c:LINE` stops there; `print EXPR` shows a value,
  `info locals` all local variables, `next`/`step`/`continue` move on.

**Remember:** `break`, `run`, `print`.
