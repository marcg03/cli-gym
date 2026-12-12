`sh run.sh` mounts a tmpfs on `/srv/drop` in a new mount namespace, yet the
tmpfs then shows up on the machine too. Fix `run.sh` so the mount stays inside
its namespace.
