# Answer: Give a locked-down service back one power

```sh
journalctl -u app       # chown: changing ownership of '/srv/data/f': Operation not permitted
systemctl edit app       # in the editor, add:
#   [Service]
#   CapabilityBoundingSet=CAP_CHOWN
systemctl restart app
```

- Root with an empty or small bounding set can't do what the missing
  capability covers: changing a file's owner needs `CAP_CHOWN`.
- Lines of `CapabilityBoundingSet=` add up, so the drop-in only adds one.

**Remember:** `Operation not permitted` as root: look at the capabilities.
