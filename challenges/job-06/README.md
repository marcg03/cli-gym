# Answer: End a process by its PID

```sh
sleep 903 &
pgrep -a sleep     # or: ps aux | grep sleep
kill 4242          # the PID it showed
```

- Every process has a PID. `ps aux` lists all of them. `pgrep name` prints the
  PIDs of processes with that name, and `-a` adds their command lines.
- PIDs work for any process, not only this shell's jobs.
- `kill -9 PID` (SIGKILL) ends a process that ignores the polite SIGTERM. Use it
  last: the program gets no chance to clean up.

**Remember:** find the PID with `pgrep`, then `kill PID`.
