`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Writing a 5 MB file to `/root/work` in it fails: `File size limit exceeded`. Let
it write files up to 10 MB.
