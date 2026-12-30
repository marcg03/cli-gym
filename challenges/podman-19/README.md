# Answer: Limit a running container's memory

```sh
podman update --memory 100m web
```

- podman saves the new limit in the container's settings, so it's still there after
  `podman restart`. crun then changes the scope through systemd and writes the container's
  cgroup.
- Kernel: it applies the new `memory.max` at once. If the group uses more than that already,
  it takes memory back, and kills if it can't.
- `--cpus` and `--pids-limit` work the same way. Writing to `memory.max` by hand
  does too, but podman won't know about it.

**Remember:** `podman update --memory 100m NAME`.
