# Answer: List NixOS containers

```sh
nixos-container list > out.txt
```

- NixOS containers are declared in `configuration.nix` (`containers.NAME =
  { config = { ... }; };`) and run as systemd-nspawn containers sharing the
  host's Nix store, each as the unit `container@NAME`.

**Remember:** `nixos-container list`.
