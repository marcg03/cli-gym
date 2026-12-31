# Answer: Add your own command to gdb

`jobs.py`:

```python
class Jobs(gdb.Command):
    """Print the prio of each job in a list: jobs EXPR"""

    def __init__(self):
        super().__init__("jobs", gdb.COMMAND_DATA, gdb.COMPLETE_EXPRESSION)

    def invoke(self, arg, from_tty):
        job = gdb.parse_and_eval(arg)
        while job:
            print(job["prio"])
            job = job["next"]

Jobs()
```

```
(gdb) source jobs.py
(gdb) jobs waiting
```

- Creating the object registers the command. `invoke` gets everything after
  the command name as one string; `gdb.string_to_argv(arg)` splits it.
- The docstring is what `help jobs` shows. `COMPLETE_EXPRESSION` gives Tab
  completion of variable names.

**Remember:** `class X(gdb.Command)`: name in `super().__init__`, work in `invoke(self, arg, from_tty)`, then `X()`.
