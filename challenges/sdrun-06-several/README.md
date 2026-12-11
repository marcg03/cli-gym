# Answer: Lock down a one-off command

```sh
systemd-run -P -q -E PATH -p PrivateNetwork=yes -p PrivateTmp=yes \
  -p ProtectHome=yes -p NoNewPrivileges=yes "$@"
```

- Repeat `-p` for each property. `systemd-analyze security` can't score a
  transient unit after it's gone, so test settings on a unit file first.

**Remember:** One `-p` per property.
