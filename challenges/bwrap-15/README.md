# Answer: Fix a sandbox recipe that finds no shell

```sh
ls -l /bin/sh       # /bin/sh -> /nix/store/...-bash/bin/sh
bwrap --ro-bind /nix/store /nix/store --ro-bind /run/current-system /run/current-system \
  --ro-bind /usr /usr --ro-bind /bin /bin --dev /dev --proc /proc --tmpfs /tmp "$@"
```

- On NixOS, `/bin/sh` and every program on `PATH` are links into `/nix/store`
  (through `/run/current-system/sw/bin`). A sandbox must bind the store, or
  only the closure of what it runs.

**Remember:** On NixOS, bind `/nix/store` (and `/run/current-system` for `PATH`).
