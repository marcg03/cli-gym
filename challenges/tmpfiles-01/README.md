# Answer: Create a runtime folder at boot

```sh
echo 'd /run/ledger 0750 root root -' > /etc/tmpfiles.d/ledger.conf
systemd-tmpfiles --create
```

- Fields: type, path, mode, user, group, age, argument. `d` makes a folder, `f` a
  file, `L` a symlink, `z` fixes permissions; the age field cleans old files
  (`/tmp`).
- `/run` is empty at every boot, so anything that must exist there comes from
  here, or `RuntimeDirectory=` in the service.

**Remember:** `d /path mode user group -` in `/etc/tmpfiles.d/*.conf`.
