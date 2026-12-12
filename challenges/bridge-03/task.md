Write these scripts in `/root`, each running its arguments (`"$@"`) with at most 50 MB of memory, each
with a different tool:

- `cgroup.sh` with `mkdir` and `echo` in `/sys/fs/cgroup`, by hand
- `scope.sh` with `systemd-run --scope`
- `systemd.sh` with `systemd-run`, as a service
- `podman.sh` with `podman`, in the image `gym-app:1`
