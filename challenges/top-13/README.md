# Answer: Log one process's CPU use over time

```sh
top -b -d 0.5 -n 6 -p "$(pgrep cruncher)" | awk '$1 ~ /^[0-9]+$/ {print $9}' > out.txt
```

- `-b` batch, `-d` delay, `-n` count and `-p` one PID make top a sampler for
  scripts; awk keeps the process rows (first field a number) and prints the
  9th column, `%CPU`.
- `%CPU` is the share of one CPU over the last interval: the kernel counts
  CPU time per task (`/proc/PID/stat`), top divides the difference by the
  time between updates.

**Remember:** `top -b -d 0.5 -n 6 -p PID | awk`.
