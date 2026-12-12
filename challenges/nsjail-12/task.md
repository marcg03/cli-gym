`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Make `sethostname` fail with `Operation not permitted` in it, using an inline
seccomp policy, while every other call is allowed.
