# Answer: Build a source distribution

```sh
python3 -m build --sdist --no-isolation
```

- An sdist (`name-1.0.tar.gz`) is the source plus `PKG-INFO`; installing
  it means building it. A wheel is built, ready to unpack. PyPI gets both:
  `python -m build` with no option builds the sdist, then the wheel from it.

**Remember:** `python -m build --sdist`.
