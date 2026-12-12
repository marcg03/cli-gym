`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
It switches to `nobody`. Also reset the environment as for a login of that
user (`HOME`, `USER`, `SHELL`...), dropping everything else.
