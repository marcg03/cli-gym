# Answer: Put a limit on a process that already runs without one

```sh
busctl call org.freedesktop.systemd1 /org/freedesktop/systemd1 \
  org.freedesktop.systemd1.Manager StartTransientUnit 'ssa(sv)a(sa(sv))' \
  late.scope fail \
  2 PIDs au 1 "$(pgrep -fx 'sleep 4242')" MemoryMax t $((200 * 1024 * 1024)) \
  0
```

- This is the request behind every scope: "these PIDs exist, group them". `systemd-run` can't
  send it for another process, only for itself.
- The arguments: the name, what to do if it exists, 2 properties (a list of 1 PID, a number
  of bytes), 0 further units.
- Only the PIDs you list move. Children they started earlier stay where they were, children
  started later are in the scope.
- Kernel: memory already in use stays counted in the old group.

**Remember:** a running process gets a scope through D-Bus: `StartTransientUnit` with `PIDs`.
