# Answer: Upgrade an installed package

```sh
.venv/bin/pip install -U geo
```

- Without `-U` (`--upgrade`) pip says "Requirement already satisfied".
  `pip install --force-reinstall` reinstalls the same version;
  `pip uninstall geo` removes it.

**Remember:** `pip install -U PKG`.
