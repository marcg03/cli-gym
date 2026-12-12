`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Run the container in a user namespace of its own, so its root isn't the
machine's root.
