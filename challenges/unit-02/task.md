`systemctl enable backup` fails: the unit has no installation section. Fix
`/etc/systemd/system/backup.service` so it starts with `multi-user.target`, then
enable it.
