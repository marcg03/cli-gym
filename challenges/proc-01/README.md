# Answer: Find a process ID

```sh
pgrep -x hog > out.txt
```

- `pgrep name` prints the PIDs of processes whose name contains name. `-x`
  wants the exact name, `-a` adds the command line.
- `ps aux` lists every process with its owner, CPU, memory and command.

**Remember:** `pgrep -x name` gives the PID.
