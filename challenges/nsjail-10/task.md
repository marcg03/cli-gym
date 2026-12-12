`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
A program in it fails with `Too many open files` as soon as it opens 40 files.
Let it open up to 1024.
