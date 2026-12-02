# Answer: Get a function's return value

```sh
gdb -q -batch -ex 'break score' -ex run -ex finish ./rank
```

- `finish` runs until the current function returns and prints `Value returned`.
  `next` steps over a line, `step` into calls, `until` past a loop.

**Remember:** `finish` prints the return value.
