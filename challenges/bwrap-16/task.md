`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
It should hide the rest of `/root` but let the command write `/root/work`.
Yet `/root/work` is gone in the sandbox. Fix it.
