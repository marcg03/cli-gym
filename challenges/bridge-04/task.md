Write these scripts in `/root`, each running its arguments (`"$@"`) with `/home` empty (the rest of the machine stays visible), each
with a different tool:

- `unshare.sh` with `unshare`
- `bwrap.sh` with `bwrap`
- `systemd.sh` with `systemd-run`, as a service
- `nsjail.sh` with `nsjail`
