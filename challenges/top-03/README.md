# Answer: Watch a single process

```sh
top -b -n 1 -p "$(pgrep -f 'worker 4343')" > out.txt
```

- `-p PID` watches only that process; repeat it or give a comma list
  (`-p 12,34`), up to 20. The summary lines on top still cover the whole
  system.
- In interactive top, `=` (or `u`) goes back to all processes.

**Remember:** `top -p PID`, `-p 1,2,3`.
