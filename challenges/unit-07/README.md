# Answer: Start one service after another

```ini
[Unit]
After=db.service
Wants=db.service
```

- `After=` only orders: if both start, db goes first. `Wants=` pulls db in.
  You usually need both. `Requires=` also stops app when db fails.

**Remember:** order with `After=`, pull in with `Wants=`.
