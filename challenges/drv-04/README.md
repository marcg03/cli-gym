# Answer: Read a device's udev property

```sh
udevadm info /dev/vda                                  # all of them, E: lines
udevadm info -q property --property=ID_PATH --value /dev/vda > out.txt
```

- udev attaches properties to every device: its path, serial, filesystem UUID...
  Rules match on them, and the links in `/dev/disk/by-path/` and `by-id/` come from
  them.
- `ID_PATH` names where the device sits on the bus, so it stays the same when the
  disks are renamed.

**Remember:** `udevadm info /dev/x` lists a device's properties.
