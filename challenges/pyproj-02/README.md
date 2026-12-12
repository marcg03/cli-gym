# Answer: Install a project for development

```sh
.venv/bin/pip install -e . --no-build-isolation
```

- `-e` (editable) installs a link to the source folder instead of a copy,
  plus the commands. Normally just `pip install -e .`;
  `--no-build-isolation` uses the installed setuptools instead of
  downloading one (no network here). uv: `uv pip install -e .`.

**Remember:** `pip install -e .`.
