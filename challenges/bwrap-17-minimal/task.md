Write `/root/box.sh`, which runs its arguments (`"$@"`) with `bwrap` in a minimal
sandbox:

- read-only: `/nix/store` and `/run/current-system` only (no `/etc`, no `/root`)
- writable: `/root/work`, which is also the starting folder
- fresh `/dev`, `/proc` and an empty `/tmp`
- its own PID namespace and no network
- it dies if `box.sh` dies
