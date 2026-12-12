# Answer: Walk files with pathlib

```python
from pathlib import Path
for p in sorted(Path('logs').rglob('*.log')):
    print(p, p.stat().st_size)
```

- `Path` joins with `/`, has `.name`, `.suffix`, `.parent`, `.read_text()`,
  `.glob()` and `.rglob()` (recursive).

**Remember:** `pathlib.Path(...).rglob('*.x')`.
