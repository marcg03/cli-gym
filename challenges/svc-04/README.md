# Answer: List failed services

```sh
systemctl --failed --plain --no-legend | awk '{print $1}' > out.txt
```

- `systemctl --failed` lists the units that failed. `systemctl list-units`
  shows all of them.
- Then `systemctl status name` and `journalctl -u name` say why.

**Remember:** `systemctl --failed`.
