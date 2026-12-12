# Answer: List the services on D-Bus

```sh
busctl list --no-legend | awk '$1 == "org.freedesktop.login1" { print $2 }' > out.txt
busctl --user list
```

- D-Bus is the message bus programs use to talk to system services:
  `org.freedesktop.login1` is systemd-logind, `systemd1` is systemd itself,
  `NetworkManager`, `UDisks2`...
- Names starting with `:1.` are connections without a well-known name.

**Remember:** `busctl list`.
