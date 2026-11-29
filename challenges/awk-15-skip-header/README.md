# Answer: Skip the header line

```sh
awk 'NR > 1' orders.csv > out.txt
```

- `NR` (number of records) is the current line number, counting from 1.
- `NR > 1` is true for every line but the first. `NR == 3` picks line 3 alone.

**Remember:** `awk 'NR > 1'` skips a header.
