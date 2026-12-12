`ruff check` reports `F401 'geo.core.area' imported but unused` in
`geo/__init__.py`, but the import is there so users can write
`from geo import area`. Make ruff pass the way that tells it the name is
exported, keeping `from geo import area` working.

