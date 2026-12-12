`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Run it in its own PID namespace, with a `/proc` that shows only its own
processes.
