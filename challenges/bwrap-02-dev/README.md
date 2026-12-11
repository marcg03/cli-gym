# Answer: Give a sandbox a fresh /dev

```sh
bwrap --ro-bind / / --dev /dev "$@"
```

- `--dev /dev` mounts a new tmpfs with `null`, `zero`, `full`, `random`,
  `urandom`, `tty`, a private `pts` and `shm`. No disks, no `kmsg`.

**Remember:** `--dev /dev`.
