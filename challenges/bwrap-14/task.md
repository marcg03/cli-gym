`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Give it a new namespace of every kind bwrap knows (user, IPC, PID, network,
UTS, cgroup) with one option.
