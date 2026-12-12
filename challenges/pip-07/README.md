# Answer: Find and fix a broken requirement

```sh
.venv/bin/pip check
# shapes 1.0 has requirement geo>=1.5, but you have geo 1.0.
.venv/bin/pip install 'geo>=1.5'
```

- `pip check` verifies that every installed package's requirements are
  met; pip installs with `--no-deps`, or installing two things separately,
  can leave them broken. pip's resolver otherwise refuses conflicts
  ("ResolutionImpossible").

**Remember:** `pip check`.
