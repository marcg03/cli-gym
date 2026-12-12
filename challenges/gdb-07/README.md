# Answer: Get a function's return value

```sh
gdb -q -batch -ex 'break score' -ex run -ex finish ./rank 2>/dev/null | sed -n 's/^Value returned is \$[0-9]* = //p' > out.txt
```

- `finish` runs until the current function returns and prints `Value returned`.
  `next` steps over a line, `step` into calls, `until` past a loop.

**Remember:** `finish` prints the return value.
