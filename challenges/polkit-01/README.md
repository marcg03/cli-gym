# Answer: Check that polkit runs

```sh
systemctl show -p MainPID --value polkit > out.txt
systemctl status polkit     # polkit.service, Main PID: ... (polkitd)
```

- polkit decides whether a normal user may ask a system service for something
  privileged: start a unit, mount a disk, shut down. Without it running, those
  requests fail.

**Remember:** `systemctl status polkit`.
