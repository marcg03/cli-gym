# Answer: Count events for a command

```sh
perf stat -o out.txt ./hot
perf stat ./hot
perf stat -e task-clock,context-switches,page-faults ./hot
```

- `perf stat` counts events for a whole run: CPU time, context switches,
  faults, and (on real hardware) cycles, instructions, cache misses. `-o` writes
  the summary to a file, `-r 5` repeats and shows the variance.

**Remember:** `perf stat [-e events] [-r N] cmd`.
