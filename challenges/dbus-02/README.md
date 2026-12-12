# Answer: Read a D-Bus property

```sh
busctl get-property org.freedesktop.systemd1 /org/freedesktop/systemd1 org.freedesktop.systemd1.Manager Version | sed 's/^s "//; s/"$//' > out.txt
busctl list                                       # services on the system bus
busctl tree org.freedesktop.systemd1              # their objects
busctl introspect org.freedesktop.systemd1 /org/freedesktop/systemd1   # methods, properties
busctl get-property org.freedesktop.systemd1 /org/freedesktop/systemd1 \
  org.freedesktop.systemd1.Manager Version        # s "258.1"
```

- D-Bus is how system services talk: systemd, logind, NetworkManager, udisks,
  polkit. A service owns a name, exposes objects (paths), each with interfaces of
  methods, properties and signals.
- The system bus is shared, the session bus belongs to your login.
  `busctl --user` for the session one; `dbus-send` and `gdbus` are other clients.

**Remember:** `busctl introspect service object`, `busctl get-property ...`.
