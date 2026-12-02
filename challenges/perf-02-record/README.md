# Answer: Find the hot function

```sh
perf record ./hot                # writes perf.data; -g adds call graphs
perf report                      # interactive; --stdio for text
perf report --stdio --sort symbol | sed -n 's/^ *[0-9.]*%.*\] \([a-z_]*\).*/\1/p' | head -n 1 > out.txt
```

- `record` samples where the CPU is; `report` ranks functions by samples. `-g`
  records call stacks (callers too). Build with `-g` for names and lines;
  `perf annotate crunch` shows the hot instructions.

**Remember:** `perf record -g cmd`, `perf report`.
