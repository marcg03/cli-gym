# Answer: Give a Python project a command

```toml
[project.scripts]
greet = "greet:main"
```

- On install, pip writes a small `bin/greet` that imports the module and
  calls the function. `[project.gui-scripts]` for GUI apps; the old
  setup.py way was `entry_points={"console_scripts": [...]}`.

**Remember:** `[project.scripts] name = "module:function"`.
