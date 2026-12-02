# Answer: Fix a service killed for memory

```sh
systemctl status cruncher                  # Result: oom-kill
systemctl show -p MemoryMax cruncher       # 67108864: 64 MiB
systemctl set-property cruncher MemoryMax=256M   # --runtime here: NixOS' /etc is read-only
systemctl restart cruncher
```

- `Result: oom-kill` in `systemctl status` means the kernel killed the service for
  memory. Check its limit (`MemoryMax=`, or `MemoryHigh=` that slows it first) before
  blaming the machine.
- `systemd-cgtop` shows each service's memory live.

**Remember:** `Result: oom-kill`: `systemctl show -p MemoryMax`, then
`systemctl set-property name MemoryMax=`.
