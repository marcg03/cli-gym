`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
`box.sh` is a common recipe from another distribution, and on this NixOS
machine every command fails with `execvp /bin/sh: No such file or directory`.
Make it work, while it still hides `/root` and `/etc`.
