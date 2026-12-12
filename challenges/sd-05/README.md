# Answer: Change the hostname

```sh
hostnamectl hostname --transient lab
```

- `hostnamectl` alone shows the static and transient hostnames, OS and kernel.
  The transient name is the kernel's, lost at reboot; the static one lives in
  `/etc/hostname` and wins: while it is set, `--transient` is ignored.
  Without `--transient`, `hostnamectl hostname NAME` sets the static name too.

**Remember:** `hostnamectl hostname --transient NAME`.
