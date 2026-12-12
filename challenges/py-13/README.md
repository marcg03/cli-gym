# Answer: Group consecutive items

```python
rows = sorted(rows)
for region, group in groupby(rows, key=lambda r: r[0]): ...
```

- `groupby` groups only *consecutive* equal keys: unsorted input gives the same
  region several times. Sort by the same key first.

**Remember:** sort before `itertools.groupby`.
