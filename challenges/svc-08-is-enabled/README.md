# Answer: Ask whether services start at boot

```sh
systemctl is-enabled alpha beta delta > out.txt
```

- `enabled` starts at boot, `disabled` doesn't, `static` has no `[Install]`
  section so it can't be enabled: it only runs when something else needs it.
- `masked` means it can't be started at all.

**Remember:** `systemctl is-enabled name`.
