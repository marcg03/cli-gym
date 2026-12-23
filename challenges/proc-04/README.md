# Answer: Find who holds a file open

```sh
lsof /var/log/ledger.log | awk 'NR == 2 {print $1}' > out.txt
```

- `lsof file` lists the processes that have the file open, with their command
  name and PID. `lsof -p PID` lists everything one process has open.
- Line 1 of the output is the header (`COMMAND PID USER ...`), so the first
  process is on line 2: `NR == 2`.
- `fuser file` prints just the PIDs.

**Remember:** `lsof file` shows who has it open.
