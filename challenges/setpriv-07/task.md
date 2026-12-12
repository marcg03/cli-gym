`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
It forbids all writes with Landlock. Let the command create, write and delete
files in `/root/work`, and nowhere else.
