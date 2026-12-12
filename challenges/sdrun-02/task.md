`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Add one unit property so the command sees the whole file system read-only
(except `/dev`, `/proc` and `/sys`).
