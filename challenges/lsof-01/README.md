# Answer: Find which process holds a file open

```sh
lsof -t ledger.db > out.txt
```

- `-t` (terse) prints PIDs only, one per line, for `kill $(lsof -t FILE)`.
- Without `-t`: COMMAND, PID, USER, FD, TYPE, DEVICE, SIZE/OFF, NODE, NAME.
- lsof exits 1 when nothing has the file open.
- lsof is userspace: it reads `/proc/PID/fd` and friends; the kernel keeps the
  open file table.

**Remember:** `lsof FILE` lists the processes that have FILE open; `-t` prints only their PIDs.
