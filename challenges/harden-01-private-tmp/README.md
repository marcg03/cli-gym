# Answer: Give a service its own /tmp

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   PrivateTmp=yes
systemctl restart app
```

- The service gets a fresh `/tmp` and `/var/tmp` in its own mount namespace.
  On the machine they live in `/tmp/systemd-private-*-app.service-*/` and are
  deleted when it stops.
- Settings apply at the next start: `systemctl edit` reloads, it doesn't restart.

**Remember:** `PrivateTmp=yes`.
