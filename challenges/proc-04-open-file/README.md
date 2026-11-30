# Answer: Find who holds a file open

```sh
lsof /var/log/ledger.log
```

- `lsof file` lists the processes that have the file open, with their command
  name and PID. `lsof -p PID` lists everything one process has open.
- `fuser file` prints just the PIDs.

**Remember:** `lsof file` shows who has it open.
