# Answer: An import that is there on purpose

```python
from geo.core import area

__all__ = ["area"]
```

- In an `__init__.py`, names listed in `__all__` (or imported as
  `import area as area`) count as a public re-export. `# noqa: F401` also
  silences it, but hides the intent; `per-file-ignores` for whole files.

**Remember:** re-export with `__all__`.
