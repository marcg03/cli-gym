# Answer: Open htop on chosen processes only

```sh
htop -p "$(pgrep -d, -f /tmp/zoo/worker)"
```

- `-p PID,PID,...` / `--pid=` limits the list to those processes (comma
  separated, no spaces). `pgrep -d,` joins PIDs with commas.
- Not saved: plain `htop` shows everything again.

**Remember:** `htop -p 12,34`.
