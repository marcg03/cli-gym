# Answer: Find the hot function

```sh
perf record -g ./hot            # writes perf.data
perf report                     # interactive; --stdio for text
```

- `record` samples where the CPU is; `report` ranks functions by samples. `-g`
  records call stacks (callers too). Build with `-g` for names and lines;
  `perf annotate crunch` shows the hot instructions.

**Remember:** `perf record -g cmd`, `perf report`.
