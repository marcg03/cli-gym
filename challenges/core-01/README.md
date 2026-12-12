# Answer: Read which signal killed a program

```sh
gdb ./calc core        # "Program terminated with signal SIGFPE, Arithmetic exception."
```

- A core dump is a snapshot of the process's memory and registers at the moment
  it died. `gdb PROGRAM CORE` loads both, and its first lines say who made the
  core and which signal ended it.
- SIGFPE here is an integer division by zero (`sum / n` with n = 0). Despite the
  name, floating point division by zero does not trap: it gives inf.

**Remember:** `gdb ./prog core`: "Program terminated with signal ...".
