# Answer: List the services on D-Bus

```sh
busctl list       # every name on the system bus, with its PID and process
busctl --user list
```

- D-Bus is the message bus programs use to talk to system services:
  `org.freedesktop.login1` is systemd-logind, `systemd1` is systemd itself,
  `NetworkManager`, `UDisks2`...
- Names starting with `:1.` are connections without a well-known name.

**Remember:** `busctl list`.
