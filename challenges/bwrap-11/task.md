`/root/box.sh` runs its arguments in a sandbox: `bash box.sh cmd args`.
Make the text `port=8080` appear in it as the read-only file `/etc/app.conf`,
without creating that file anywhere on disk.
