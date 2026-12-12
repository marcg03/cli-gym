# Answer: Fix a shared default list

```python
def add_tag(tag, tags=None):
    if tags is None:
        tags = []
```

- Default values are created once, when `def` runs, and shared by every call.
  A mutable default (`[]`, `{}`) keeps what earlier calls put in it. Use `None`.

**Remember:** never use `[]` or `{}` as a default argument.
