# Answer: See which slice a service is in

```sh
systemctl show -p Slice --value worker > out.txt
```

- systemd: a slice is a unit that groups other units, to give them limits together.
  Every service is in exactly one, `system.slice` unless its file says `Slice=`.
- Kernel: it knows nothing of slices. It only sees a folder,
  `/sys/fs/cgroup/batch.slice/`, with the service's folder in it.
- `systemctl status worker` shows it too, on the `CGroup:` line.

**Remember:** `systemctl show -p Slice UNIT`.
