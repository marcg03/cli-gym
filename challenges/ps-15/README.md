# Answer: Count a process's threads

```sh
ps -C janitor -o nlwp= > out.txt
```

- `nlwp` (number of light-weight processes, also `thcount`) counts the
  threads, the main one included. STAT shows `l` for multi-threaded.
- The kernel lists them in `/proc/PID/task/`, and `Threads:` in
  `/proc/PID/status`.

**Remember:** `ps -o nlwp`.
