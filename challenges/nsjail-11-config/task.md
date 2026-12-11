`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
It reads `/root/box.cfg`. Write that config so the jail runs the command once,
with the machine's `/` bound read-only as its root, the hostname `box`, and your
`PATH`.
