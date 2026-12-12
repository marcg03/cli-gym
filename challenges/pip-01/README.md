# Answer: Install a requirements file

```sh
.venv/bin/pip install -r requirements.txt
```

- Or activate first (`. .venv/bin/activate`, then `pip install -r ...`).
  A requirements file is one PEP 508 specifier per line (`geo==1.0`,
  `geo>=1,<2`), plus options such as `-c constraints.txt` or `-e .`.

**Remember:** `pip install -r requirements.txt`.
