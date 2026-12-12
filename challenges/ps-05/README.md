# Answer: Find a process's parent

```sh
ps -o comm= -p $(ps -o ppid= -p $(pgrep -f 'worker 4242')) > out.txt
```

- Every process has a parent (`ppid`). `ps -p PID` selects one process.
  `pstree -p` and `ps --forest` show the whole tree. `ppid=` pads with spaces,
  so leave `$( )` unquoted here.

**Remember:** `ps -o ppid= -p PID`, `pstree`.
