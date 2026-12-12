`/srv/ct` holds a tiny system (busybox). Write `/root/box.sh`, which runs its
arguments (`"$@"`) in a container on that folder with `systemd-nspawn`, without
nspawn's own messages, its input and output passed straight through.
