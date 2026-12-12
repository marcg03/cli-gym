# Answer: Run code in the project environment

```sh
cd app
uv run report.py > out.txt
```

- `uv run` first makes `.venv` match `uv.lock` (creating both if needed),
  then runs the file or command in it: `uv run pytest`, `uv run python`,
  `uv run app` for a project command. No activating.
- `--with pkg` adds a package for this run only.

**Remember:** `uv run FILE|CMD`.
