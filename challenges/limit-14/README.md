# Answer: Share one limit between commands started apart

```sh
systemctl set-property --runtime builds.slice MemoryMax=300M
systemd-run --scope --slice=builds ./web.sh
systemd-run --scope --slice=builds ./api.sh
```

- `-p MemoryMax=` on each command gives each its own limit. Set it on
  the slice to share it.
- The slice is made when its first unit starts. With `--runtime` the setting lasts until
  reboot.

**Remember:** one limit for several commands: `--slice=NAME`, limit on the slice.
