# Answer: Average a column

```sh
awk '{sum += $2} END {print sum / NR}' sales.txt > out.txt
```

- In `END`, `NR` still holds the number of the last line: how many lines there were.
- `sum / NR` is the average. awk does floating-point math, so the result can have
  decimals.

**Remember:** `sum / NR` in `END` is the average.
