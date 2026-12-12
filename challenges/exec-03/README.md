# Answer: Keep a capability across exec

```sh
setpriv --reuid=nobody --regid=nogroup --clear-groups \
  --inh-caps=+net_bind_service --ambient-caps=+net_bind_service /root/serve
```

- On execve, a process that isn't root loses its capabilities, unless the file
  carries them or they are in the ambient set.
- A capability can only be ambient if it is also permitted and inheritable:
  hence `--inh-caps` first.
- systemd does it with `AmbientCapabilities=`.
- Linux only: capabilities (the POSIX draft was withdrawn), ambient since 4.3.

**Remember:** ambient caps survive exec; they need inheritable and permitted.
