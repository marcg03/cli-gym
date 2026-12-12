# Answer: Fix a udev rule that does nothing

```sh
cat /run/udev/rules.d/90-backup.rules     # SYMLINK=="backup": a test, not an assignment
sed -i 's/SYMLINK==/SYMLINK+=/' /run/udev/rules.d/90-backup.rules
udevadm control --reload && udevadm trigger /dev/vda
udevadm test /sys/block/vda 2>&1 | grep -i backup
```

- `==` compares and `+=` or `=` assigns. With `==` the rule only checks whether a
  link named backup exists already, and does nothing.
- `udevadm test /sys/...` runs the rules for one device and prints what each
  does, the first thing to try when a rule seems ignored.
- A rule only applies on the next event: after editing, reload and trigger.

**Remember:** a silent rule: check `==` versus `+=`, then `udevadm test`.
