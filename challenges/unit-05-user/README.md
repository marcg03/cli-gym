# Answer: Run a service as another user

```ini
[Service]
User=alice
```

- Services run as root unless `User=` (and `Group=`) say otherwise. Run as little
  as possible as root.

**Remember:** `User=name` in `[Service]`.
