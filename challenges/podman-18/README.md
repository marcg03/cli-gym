# Answer: Find which container a busy process belongs to

```sh
top -b -n 1 | head                  # the PID
cat /proc/PID/cgroup                # .../libpod-ID.scope/container
podman ps --no-trunc | grep ID
```

- Kernel: it knows no container names, only the cgroup path. podman puts the
  container's ID in the scope's name, so the path leads from any process on the host
  back to its container.
- The other way round, `podman top NAME hpid` lists a container's PIDs on the host.
- `podman stats` shows the use per container directly.

**Remember:** `/proc/PID/cgroup` holds the container's ID.
