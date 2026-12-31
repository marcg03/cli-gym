# Answer: Catch a crash that happens now and then

`until-crash.py`:

```python
while gdb.selected_inferior().pid == 0:
    gdb.execute("run", to_string=True)
print(int(gdb.parse_and_eval("ticket")))
```

```sh
gdb -q -batch -x until-crash.py ./flaky 2>/dev/null | tail -n 1 > out.txt
```

- gdb calls the program it debugs the inferior. Its `pid` is 0 before it
  starts and after it exits; after a crash the process is still there, stopped
  at the signal (the kernel tells the tracer before it delivers SIGSEGV).
- `gdb.execute(CMD, to_string=True)` returns gdb's output as a string
  instead of printing it.
- Leave out `-batch` and you get the prompt at the crash, with everything to
  inspect.

**Remember:** loop `gdb.execute("run")` while `gdb.selected_inferior().pid == 0`.
