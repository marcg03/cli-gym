# Answer: List the slices in use

```sh
systemctl list-units -t slice --plain --no-legend | awk '{print $1}' > out.txt
```

- `-.slice` is the root of the tree, `/sys/fs/cgroup` itself. `system.slice` holds
  services and `user.slice` login sessions.
- A slice needs no unit file: naming one in `Slice=` is enough for systemd to create it.
- `systemd-cgls` shows them as a tree, with what is inside.

**Remember:** `systemctl list-units -t slice`.
