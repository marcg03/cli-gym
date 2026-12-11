`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
It already has its own PID namespace. Make the command itself PID 1 there,
instead of bwrap.
