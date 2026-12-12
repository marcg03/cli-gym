`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
It fails: systemd refuses the property it sets. Fix it, so that the command
still has no network and you still get its output and exit status.
