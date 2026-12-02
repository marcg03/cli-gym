# Answer: Run a script on a noexec mount

```sh
ls -l /data/run.sh         # -rwxr-xr-x: the file is fine
findmnt /data              # ... rw,noexec,...
mount -o remount,exec /data
```

- `noexec` on a mount forbids running any file on it, whatever its permissions.
  It is common on `/tmp`, `/dev/shm` and USB sticks.
- `sh /data/run.sh` still works, because then `sh` is what runs.
- For good: remove `noexec` from the mount's options in `/etc/fstab`.

**Remember:** "Permission denied" on an executable file: `findmnt` for noexec.
