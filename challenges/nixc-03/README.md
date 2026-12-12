# Answer: Start a NixOS container

```sh
nixos-container start db       # or: systemctl start container@db
nixos-container status db      # up
```

- `autoStart = true` adds `container@NAME` to `multi-user.target`; otherwise
  start it by hand. `nixos-container stop`, `restart` and `update` (after a
  rebuild) work the same.

**Remember:** `nixos-container start NAME` = `systemctl start container@NAME`.
