`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Give it a fresh `/dev` with only the basic devices (`null`, `zero`, `tty`...), not
the machine's.
