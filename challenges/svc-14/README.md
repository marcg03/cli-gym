# Answer: List the running services

```sh
systemctl list-units --type=service --state=running --no-legend --plain | awk '{print $1}' > out.txt
```

- `list-units` shows loaded units. `--type=service` (or `-t service`) and
  `--state=running` filter. `--all` includes inactive ones.
- `--no-legend` drops the header and footer, `--plain` the bullet marks.

**Remember:** `systemctl list-units -t service --state=running`.
