# Answer: Run a command in a NixOS container

```sh
nixos-container run web -- cat /etc/gym-token > out.txt
nixos-container root-login web     # a root shell inside
```

- `run NAME -- CMD` runs a command inside; `root-login` opens a shell.
  `machinectl shell web` works too: they are nspawn machines.

**Remember:** `nixos-container run NAME -- cmd`.
