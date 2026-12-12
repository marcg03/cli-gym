# Answer: Write a version range

```toml
dependencies = [
    "geo>=1.4,<2",          # or "geo~=1.4"
    "colorama; sys_platform == 'win32'",
]
```

- PEP 508 specifiers: name, optional `[extras]`, version (PEP 440), and
  after `;` an environment marker (`python_version < '3.11'`,
  `sys_platform`, `platform_machine`). Libraries use ranges; lock files
  pin exact versions for applications.

**Remember:** `"pkg>=1.4,<2; marker"`.
