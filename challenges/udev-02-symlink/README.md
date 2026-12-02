# Answer: Name a device with a udev rule

```sh
echo 'KERNEL=="vda", SYMLINK+="backup"' > /etc/udev/rules.d/90-backup.rules
udevadm control --reload       # read the rules again
udevadm trigger /dev/vda       # replay the device's event, so the rule applies now
ls -l /dev/backup
```

- A rule is match keys (`==`) then assignments (`=`, `+=`). Match on what
  `udevadm info -a /dev/vda` shows: `KERNEL`, `SUBSYSTEM`, `ATTRS{serial}`...
- `SYMLINK+=` adds a link, `MODE=` and `GROUP=` set permissions, `NAME=` renames
  a network interface.
- Rules apply when an event happens: reload, then trigger.

**Remember:** `KERNEL=="x", SYMLINK+="name"`, then `udevadm control --reload` and
`udevadm trigger`.
