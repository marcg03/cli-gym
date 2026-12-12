# Answer: Read command-line options

```python
import argparse
p = argparse.ArgumentParser()
p.add_argument('--name', default='world')
p.add_argument('--times', type=int, default=1)
a = p.parse_args()
```

- argparse builds `--help` and errors for free. `type=int` converts,
  `action='store_true'` makes a flag, positional arguments have no `--`.

**Remember:** argparse: `add_argument('--x', type=, default=)`.
