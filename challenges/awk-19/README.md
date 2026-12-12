# Answer: Find the largest value

```sh
awk '$2 > max {max = $2} END {print max}' sales.txt > out.txt
```

- `max` starts at 0. Each line that beats it becomes the new `max`.
- For values that can be negative, start from the first line:
  `NR == 1 || $2 > max {max = $2}`.

**Remember:** `$2 > max {max = $2}` keeps the largest value.
