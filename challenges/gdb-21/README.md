# Answer: Make gdb show a struct in readable form

`money.py`:

```python
class Money:
    def __init__(self, val):
        self.val = val

    def to_string(self):
        cents = int(self.val["cents"])
        return f"{cents // 100}.{cents % 100:02} {self.val['currency'].string()}"

def lookup(val):
    if val.type.strip_typedefs().tag == "money":
        return Money(val)

gdb.pretty_printers.append(lookup)
```

```
(gdb) source money.py
(gdb) print coffee
$1 = 12.50 EUR
```

- For each value it prints, gdb asks the functions in `gdb.pretty_printers`.
  One returns an object with `to_string()`, or `None` for "not mine".
- `type.tag` is the struct's name without `struct`; `strip_typedefs()` makes
  it work through a typedef.
- `print/r coffee` shows the raw struct. This is how gdb shows a
  `std::vector` as its elements: libstdc++ ships such printers.

**Remember:** a lookup function in `gdb.pretty_printers` returns an object with `to_string()`.
