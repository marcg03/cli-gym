# Answer: Find where a program spends its CPU

```sh
perf top -p $(pidof burner)                         # live, hottest first
perf record -g -p $(pidof burner) -- sleep 5        # or record 5 seconds
perf report --stdio | head -20
```

- `perf` samples where the CPU is, many times a second, and counts by function.
  It needs symbols: a stripped binary shows only addresses.
- `perf stat cmd` counts cycles, cache misses, context switches. `-g` records call
  stacks, the input for flame graphs.
- `kernel.perf_event_paranoid` limits it for non-root users.

**Remember:** `perf top -p PID`, or `perf record` then `perf report`.
