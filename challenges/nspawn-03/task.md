`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Let the command change anything, but throw every change away at the end:
`/srv/ct` must stay untouched.
