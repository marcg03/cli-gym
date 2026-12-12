# Answer: Debug a program that takes arguments

```sh
gdb -q -batch -ex run -ex 'info line *$pc' --args ./store 5 2>/dev/null | sed -n 's/^Line \([0-9]*\).*/\1/p' > out.txt
gdb -q -batch -ex run -ex bt --args ./store 5
```

- `--args` makes everything after the program its arguments. Inside gdb,
  `run 5` works too. The backtrace shows `at store.c:LINE`.

**Remember:** `gdb --args ./prog arg...`.
