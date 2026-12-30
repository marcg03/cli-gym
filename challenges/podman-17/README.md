# Answer: Find a container's cgroup

```sh
pid=$(podman inspect -f '{{.State.Pid}}' web)
echo /sys/fs/cgroup$(sed 's/^0:://' /proc/$pid/cgroup) > out.txt
```

- Kernel: a container is an ordinary process, with namespaces for what it sees and a cgroup
  for what it may use. So `/proc/PID/cgroup` works as for any other process.
- The path is `/machine.slice/libpod-ID.scope/container`. podman's runtime (crun) asks
  systemd for the scope and makes the subfolder `container` itself.
- A scope, not a service: systemd didn't start the process, it only tracks it.

**Remember:** container to PID with `podman inspect`, then `/proc/PID/cgroup`.
