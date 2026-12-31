# Answer: Stop when a list reaches a length

`len.py`:

```python
class Len(gdb.Function):
    def __init__(self):
        super().__init__("len")

    def invoke(self, node):
        n = 0
        while node:
            n += 1
            node = node["next"]
        return n

Len()
```

```sh
gdb -q -batch -ex 'source len.py' -ex 'break poll_once if $len(inbox) == 12' -ex run -ex 'output tick' ./inbox 2>/dev/null | tail -n 1 > out.txt
```

- A `gdb.Function` is called as `$name(...)` inside expressions; its
  arguments arrive as `gdb.Value`, already evaluated. A `gdb.Command` is a
  command of its own and can't be part of an expression.
- gdb ships some: `$_streq(a, b)`, `$_strlen(s)`, `$_regex(s, re)`.
- `output x` prints a value without `$1 = `.

**Remember:** `class F(gdb.Function)` = `$f(...)`, usable in `break ... if`.
