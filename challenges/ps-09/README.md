# Answer: List a process's direct children

```sh
ps --ppid "$(pgrep -x supervisor)" -o pid= > out.txt
```

- `--ppid` takes a list of parent PIDs and selects their children only. The
  `sleep`s the workers run are grandchildren, so they stay out.
- `pgrep -P PID` does the same. For the whole subtree, look at `ps --forest`
  or `pstree -p PID`.

**Remember:** `ps --ppid PID`.
