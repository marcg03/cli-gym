# Answer: Read CSV with quoted commas

```python
import csv
with open('orders.csv', newline='') as f:
    print(round(sum(float(r['amount']) for r in csv.DictReader(f)), 2))
```

- `line.split(',')` breaks on commas inside quotes. The `csv` module handles
  quoting; `DictReader` names fields from the header, so column order doesn't
  matter.

**Remember:** parse CSV with `csv`, never `split(',')`.
