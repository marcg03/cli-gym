# Answer: Limit a service's CPU

```sh
systemctl set-property worker CPUQuota=20%     # add --runtime to forget it at reboot
cat /sys/fs/cgroup/system.slice/worker.service/cpu.max   # 20000 100000
```

- `set-property` changes a running unit's cgroup at once, and saves it as a drop-in.
- `cpu.max` is quota and period in µs: 20 ms of CPU per 100 ms. `200%` is two CPUs.
- `CPUWeight=` shares CPU by weight instead, only when it's contended.

**Remember:** `systemctl set-property unit CPUQuota=20%`.
