# Answer: Stop only when a condition holds

```sh
gdb -q -batch -ex 'break mix if i == 637' -ex run -ex 'print x' ./mix 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
```

- `break FUNC if EXPR` stops only when EXPR is true; `condition N EXPR` adds
  one to breakpoint N, `ignore N 636` skips the first 636 hits.

**Remember:** `break f if cond`, `condition`, `ignore`.
