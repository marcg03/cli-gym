# Answer: Find what changes a variable

```sh
gdb -q -batch -ex 'watch limit' -ex run ./limits
```

- A watchpoint stops when a value changes and shows old and new values and the
  line after the change: `limit = *p * 2;` in `adjust`, line 9. `rwatch`
  stops on reads, `awatch` on both.

**Remember:** `watch var` stops on change.
