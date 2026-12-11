Write `/root/box.sh`, which runs its arguments (`"$@"`) as a transient systemd
service, with `systemd-run`: it waits for the end, passes the command's output
and exit status through, prints nothing of its own, and keeps your `PATH`.
