# Answer: Add up what each caller asks for

`callers.py`:

```python
total = {}

class Take(gdb.Breakpoint):
    def stop(self):
        frame = gdb.selected_frame()
        caller = frame.older().name()
        total[caller] = total.get(caller, 0) + int(frame.read_var("bytes"))
        return False

Take("take")
gdb.execute("run")
with open("out.txt", "w") as f:
    for caller, n in total.items():
        print(caller, n, file=f)
```

```sh
gdb -q -batch -x callers.py ./pool
```

- Subclass `gdb.Breakpoint` and define `stop`: gdb calls it at every hit.
  Return `False` to carry on, `True` to stop. `dprintf` can print each call,
  but not keep totals.
- `frame.older()` is the caller's frame, `frame.read_var("x")` a variable or
  argument in that frame. `gdb.execute("CMD")` runs any gdb command.
- Inside `stop`, only look: don't `step`, `continue` or `finish` there.

**Remember:** `class B(gdb.Breakpoint)` with `stop()` returning `False` = watch without stopping.
