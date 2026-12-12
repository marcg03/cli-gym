# Answer: Make a unit enableable

```ini
[Install]
WantedBy=multi-user.target
```

- `[Install]` is only read by `enable`: `WantedBy=multi-user.target` links the
  unit into that target, which starts at boot.
- Without it, the unit is `static`.

**Remember:** `[Install] WantedBy=multi-user.target`.
