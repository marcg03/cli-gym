# Answer: Count the most common items

```python
from collections import Counter
for w, n in Counter(words).most_common(3):
    print(w, n)
```

- `Counter` counts anything iterable; `most_common(n)` sorts by count.
  `defaultdict(list)` groups.

**Remember:** `collections.Counter(...).most_common(n)`.
