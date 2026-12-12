Write these scripts in `/root`, each running its arguments (`"$@"`) with no network (only a loopback device), each
with a different tool:

- `unshare.sh` with `unshare`
- `bwrap.sh` with `bwrap`
- `systemd.sh` with `systemd-run`, as a service
- `podman.sh` with `podman`, in the image `gym-app:1`
