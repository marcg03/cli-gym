# Answer: Change a unit without editing it

```sh
systemctl edit greeter     # add [Service] and Environment=GREETING=hi
systemctl restart greeter
```

- A drop-in is a file in `/etc/systemd/system/NAME.service.d/*.conf` whose
  settings override the unit's. Package updates never overwrite it.
- `systemctl edit` opens `override.conf` there and reloads when you save.
  `systemctl revert` removes drop-ins.

**Remember:** `systemctl edit name` for overrides.
