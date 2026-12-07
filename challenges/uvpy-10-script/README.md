# Answer: A script that declares its dependencies

```sh
uv add --script report.py ./geo
uv run report.py
```

- Inline script metadata (PEP 723): a `# /// script` comment block with
  `dependencies = [...]`; `uv run` builds a cached env for it. Make it
  executable with `#!/usr/bin/env -S uv run --script`.
- `uv init --script x.py` starts one.

**Remember:** `uv add --script FILE PKG` (PEP 723).
