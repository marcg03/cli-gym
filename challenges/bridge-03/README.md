# Answer: Limit memory four ways

```sh
# cgroup.sh
mkdir -p /sys/fs/cgroup/gym
echo 50M > /sys/fs/cgroup/gym/memory.max
echo $$ > /sys/fs/cgroup/gym/cgroup.procs
exec "$@"
# scope.sh
systemd-run --scope -q -p MemoryMax=50M "$@"
# systemd.sh
systemd-run -P -q -E PATH -p MemoryMax=50M "$@"
# podman.sh
podman run --rm --memory 50m gym-app:1 "$@"
```

- Always a cgroup with `memory.max`: made by hand, by systemd for a scope
  (resource settings work there) or a service, or by podman through the OCI
  runtime. Over the limit, the kernel's OOM killer picks a process in the group.
- By hand, the parent must enable the controller (`+memory` in its
  `cgroup.subtree_control`); systemd does that.

**Remember:** Memory limit = a cgroup's `memory.max`, whatever the tool.
