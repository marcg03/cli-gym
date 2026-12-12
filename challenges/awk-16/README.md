# Answer: Add up a column

```sh
awk '{sum += $2} END {print sum}' sales.txt > out.txt
```

- Variables need no declaring and start at 0. `sum += $2` adds field 2 on each line.
- `END {...}` runs once, after the last line: the place to print totals.

**Remember:** `awk '{s += $2} END {print s}'` sums a column.
