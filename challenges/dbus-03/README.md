# Answer: Call a D-Bus method

```sh
busctl introspect org.freedesktop.systemd1 /org/freedesktop/systemd1 | grep StartUnit
#   .StartUnit  method  ss  o  -        <- takes two strings, returns an object path
busctl call org.freedesktop.systemd1 /org/freedesktop/systemd1 \
  org.freedesktop.systemd1.Manager StartUnit ss greeter.service replace
```

- `systemctl start` does exactly this call. Knowing it lets you script any service
  that speaks D-Bus, even without its command-line tool.
- The signature (`ss`) says the argument types: s string, i int, b bool, o object
  path, a array.
- `busctl monitor` shows the calls going by, to see what a tool does.

**Remember:** `busctl call service object interface method signature args...`.
