CI runs `uv sync --locked` in the uv project `app`, and it fails with "The
lockfile at `uv.lock` needs to be updated": someone edited
`pyproject.toml` by hand. Fix the project so CI passes, keeping that edit.

(No network here: uv installs from the local wheelhouse `wheels`.)
