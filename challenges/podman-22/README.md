# Answer: Fix a container that can't start its workers

```sh
podman logs pool                                     # sh: can't fork: ...unavailable
podman inspect -f "{{.HostConfig.PidsLimit}}" pool   # 5
podman update --pids-limit 50 pool
podman start pool
```

- Kernel: `fork` fails with `EAGAIN` when the cgroup has `pids.max` processes. The words
  "Resource temporarily unavailable" sound like memory, but that would be "Cannot
  allocate memory".
- podman gives each container a limit of 2048 unless you choose another. Threads count, so
  a big Java or database container can reach it.

**Remember:** can't fork with free memory: `--pids-limit`.
