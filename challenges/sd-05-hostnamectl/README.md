# Answer: Change the hostname

```sh
hostnamectl hostname lab
```

- `hostnamectl` alone shows the hostname, OS, kernel and hardware.
  `hostnamectl hostname NAME` writes the static name to `/etc/hostname` and
  applies it now. `--transient` alone is ignored while a static name is set.

**Remember:** `hostnamectl hostname NAME`.
