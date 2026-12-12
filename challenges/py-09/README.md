# Answer: Stop a module from running on import

```python
if __name__ == "__main__":
    cleanup()
```

- A module's top-level code runs on import. `__name__` is `"__main__"` only for
  the file Python was started with.

**Remember:** `if __name__ == "__main__":`.
