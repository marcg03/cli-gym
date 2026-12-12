`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
It sets a memory limit, but nsjail looks for cgroup v1 folders this machine
doesn't have, and fails. Keep the 50 MB limit and make it work.
