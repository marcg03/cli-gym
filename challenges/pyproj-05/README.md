# Answer: Check a release before uploading

```sh
python3 -m build --no-isolation
twine check dist/* > out.txt
```

- `twine check` validates the metadata and that the README renders on
  PyPI. Then `twine upload dist/*` (to TestPyPI first with
  `--repository testpypi`), or `uv publish`; in CI, PyPI's trusted
  publishing replaces API tokens.

**Remember:** `python -m build` then `twine check dist/*`.
