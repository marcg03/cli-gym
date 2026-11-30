# Answer: Change the hostname

```sh
hostnamectl hostname --transient lab
```

- `hostnamectl` alone shows the hostname, OS, kernel and hardware.
  `hostnamectl hostname NAME` sets it permanently in `/etc/hostname`; `--transient`
  only until reboot.

**Remember:** `hostnamectl` and `hostnamectl hostname NAME`.
