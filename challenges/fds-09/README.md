# Answer: Repair a garbled log

```sh
./job.sh > job.log 2>&1
```

- `> job.log 2> job.log` opens the file twice. Each open has its own position, both
  start at 0, and each write lands at its own position, over what the other wrote.
- `2>&1` doesn't open anything: it makes fd 2 a copy of fd 1 (`dup2`), so both share
  one open file and one position. Every write moves it for both.
- `>> job.log 2>> job.log` also keeps every line: with append mode the kernel writes
  at the end of the file, whatever the position. But the log then grows with each run.

**Remember:** one file for both outputs: open it once, `> file 2>&1`.
