# Answer: A development-only dependency

```sh
cd app
uv add --dev ../testkit
```

- Goes to `[dependency-groups] dev` (PEP 735), synced by default but never
  part of the published package. Other groups: `--group lint`;
  `uv sync --no-dev` leaves dev out. Optional features for users are
  extras instead: `uv add --optional plot matplotlib`.

**Remember:** `uv add --dev PKG`.
