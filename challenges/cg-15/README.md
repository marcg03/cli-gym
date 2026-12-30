# Answer: Remove a cgroup

```sh
find /sys/fs/cgroup/lab -depth -type d -exec rmdir {} \;
```

- Kernel: the files in a cgroup are its interface, and can't be deleted. `rmdir`
  removes the group, files included, although the folder doesn't look empty.
- Children go first, hence `-depth`. A group with processes in it answers `Device or
  resource busy`.
- systemd removes a unit's group when the unit stops.

**Remember:** `rmdir`, not `rm -r`, deepest first.
