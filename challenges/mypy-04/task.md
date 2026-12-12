`mypy app.py` fails with `Skipping analyzing "geo": module is installed,
but missing library stubs or py.typed marker`. geo is a third-party library
you can't change. Configure mypy in `pyproject.toml` to accept it, for geo
only.

