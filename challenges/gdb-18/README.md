# Answer: Add up part of an array in a core dump

`sum.py`:

```python
orders = gdb.parse_and_eval("orders")
total = 0
for i in range(300):
    o = orders[i]
    if o["paid"]:
        total += int(o["qty"] * o["price"])
print(total)
```

```sh
gdb -q -batch -x sum.py ./shop core.dump 2>/dev/null | tail -n 1 > out.txt
```

- `gdb.parse_and_eval("EXPR")` evaluates what `print EXPR` would and returns a
  `gdb.Value`. Index it like the C object: `v[i]` for arrays and pointers,
  `v["field"]` for structs, `v.dereference()` for `*v`.
- `int(v)` makes a plain Python number. Arithmetic between two `gdb.Value`s
  follows C: an `int` times an `int` is an `int`, and wraps at 32 bits.
- `-x FILE` runs a file of gdb commands, or Python if its name ends in `.py`
  (`source FILE` at the prompt).

**Remember:** `gdb.parse_and_eval("x")[i]["field"]`, then `int()`.
