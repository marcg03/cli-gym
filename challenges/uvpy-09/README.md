# Answer: uv as a faster pip and venv

```sh
uv venv
uv pip install ./geo
```

- `uv venv` creates `.venv`; `uv pip` takes pip's commands
  (`install -r requirements.txt`, `list`, `freeze`, `uninstall`) and acts
  on the active venv or `.venv` here (`--python PATH` for another).
  `uv pip compile requirements.in -o requirements.txt` pins like pip-tools.

**Remember:** `uv venv` + `uv pip install`.
