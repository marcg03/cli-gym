# Answer: Cut off a reader that is already in

```sh
lsof /srv/payroll.txt          # or: fuser -v /srv/payroll.txt
systemctl stop watcher         # or kill that process
```

- Kernel: permissions are checked once, when a file is opened. The open file
  descriptor keeps the access it was granted until it is closed: a later
  `chmod`, `chown` or even `rm` doesn't revoke it. Linux has no `revoke()`.
- So the only way to cut off a reader that is already in is to make the process
  close the file: stop or kill it. Opening it again now fails.

**Remember:** chmod doesn't touch open fds: find the holder (`lsof`, `fuser`)
and stop it.
