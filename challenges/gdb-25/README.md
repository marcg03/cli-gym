# Answer: Fix a gdb script that forgets the old value

```python
before = int(gdb.parse_and_eval("balance"))
```

- A `gdb.Value` is lazy: `parse_and_eval` notes where `balance` is, and gdb
  reads the memory only when the value is first used. Here that was in the
  last `print`, after `deposit` had changed it.
- `int(v)`, `float(v)` or `v.string()` read it now and give a plain Python
  object. `v.fetch_lazy()` reads it but keeps a `gdb.Value`, useful for a
  whole struct.

**Remember:** convert a `gdb.Value` (`int(v)`) before the program runs on.
