# Answer: Call a function inside a running program

```sh
gdb -p $(pgrep -x archivist) -batch -ex 'call dump_state()'
```

- gdb sets up a fake call on the process's own stack (arguments in
  registers, a return address pointing at a breakpoint), resumes it, and
  restores all registers when the function returns.
- `call` and `print` both run functions; `call` hides a `void` result.
  `call (int)puts("hi")` casts when the function has no debug info.
- Handy to make a running service dump its state or flush logs; risky if the
  process was stopped inside a lock the function needs (`malloc` inside
  `malloc`).

**Remember:** `call func(args)` runs a function inside the stopped process, then gdb resumes it on detach.
