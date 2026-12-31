# Answer: Walk a linked list in a core dump

`empty.py`:

```python
it = gdb.parse_and_eval("head")
while it:
    if it["qty"] == 0:
        print(it["name"].string())
    it = it["next"]
```

```sh
gdb -q -batch -x empty.py ./stock core.dump 2>/dev/null | grep -E '^[a-z]+-[0-9]+$' > out.txt
```

- A pointer value is false when it is NULL, so `while it:` ends the walk.
  `it["qty"]` on a pointer to a struct follows the pointer, like `it->qty`.
- `.string()` reads a `char *` up to its NUL byte as a Python string;
  `str(v)` gives what `print` shows, `0x... "bolt-3"`.
- `grep` drops the lines gdb prints when it opens the core. Writing the file
  from Python (`open("out.txt", "w")`) avoids them too.

**Remember:** `while p: ... p = p["next"]`; `.string()` for a `char *`.
