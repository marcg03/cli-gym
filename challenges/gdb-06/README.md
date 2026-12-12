# Answer: Find what changes a variable

```sh
gdb -q -batch -ex 'watch limit' -ex run -ex 'info line *$pc' ./limits 2>/dev/null | grep -v '^[0-9]' | sed -n 's/^Line \([0-9]*\).*/\1/p' | head -n 1 > out.txt
gdb -q -batch -ex 'watch limit' -ex run ./limits
```

- A watchpoint stops when a value changes and shows old and new values and the
  line after the change: `limit = *p * 2;` in `adjust`, line 9. `rwatch`
  stops on reads, `awatch` on both.

**Remember:** `watch var` stops on change.
