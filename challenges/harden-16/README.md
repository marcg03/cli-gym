# Answer: Leave a root service one capability

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   CapabilityBoundingSet=CAP_NET_BIND_SERVICE
systemctl restart app
```

- The bounding set caps what the process can ever hold. `~CAP_SYS_ADMIN`
  removes one instead; an empty assignment resets the list.
- `grep CapBnd /proc/PID/status`, then `capsh --decode=`.

**Remember:** `CapabilityBoundingSet=` keeps only the listed capabilities.
