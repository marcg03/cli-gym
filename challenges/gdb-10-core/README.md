# Answer: Read a core dump

```sh
gdb -q -batch -ex 'print pending' ./queue core.dump 2>/dev/null | sed -n 's/^\$1 = //p' > out.txt
gdb ./queue core.dump        # then: bt, print pending, info locals
```

- A core file is a snapshot of a process; open it with the same program to
  inspect the crash after the fact. `coredumpctl gdb` does this for crashes
  systemd caught; `gcore PID` dumps a live process.

**Remember:** `gdb prog core`; `coredumpctl gdb`.
