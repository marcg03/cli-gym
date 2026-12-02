# Answer: List the enabled services

```sh
systemctl list-unit-files --type=service --state=enabled --no-legend | awk '{print $1}' > out.txt
```

- `list-unit-files` lists installed unit files and whether they're enabled,
  running or not. `list-units` lists what's loaded in memory.

**Remember:** `list-unit-files` for boot settings.
