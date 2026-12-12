# Answer: Give a service a minimal /dev

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   PrivateDevices=yes
systemctl restart app
```

- The service gets a fresh `/dev` with only pseudo devices, loses
  `CAP_SYS_RAWIO` and `CAP_MKNOD`, and can't make device nodes.
- For finer control: `DevicePolicy=closed` plus `DeviceAllow=/dev/sda r`
  (a cgroup device filter).

**Remember:** `PrivateDevices=yes`.
