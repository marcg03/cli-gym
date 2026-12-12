`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
You run it as root. Keep uid 0, but empty the capability bounding set, so the
command and its children can never hold a capability.
