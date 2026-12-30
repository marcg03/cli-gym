# Answer: Fix an app that ignores its container's memory limit

In `app/start.sh`:

```sh
total=$(cat /sys/fs/cgroup/memory.max)
```

then:

```sh
podman restart app
```

- Kernel: `/proc/meminfo`, which `free` reads, is about the whole machine: no
  namespace changes it. The limit is only visible in the cgroup.
- In a container, `/sys/fs/cgroup` is its own group, thanks to the cgroup namespace, so
  the path is the same in every container.
- Without a limit the file says `max`, which a real script should handle. Java,
  Go and Node have had to learn about this too.

**Remember:** in a container, read `/sys/fs/cgroup/memory.max`, not `free`.
