# Answer: apropos finds nothing on NixOS

In `/etc/nixos/configuration.nix`:

```nix
documentation.man.cache.enable = true;
```

```sh
nixos-rebuild switch
```

- apropos and whatis read man-db's index, which NixOS doesn't build by
  default because it slows every rebuild. With the option on, it is built
  with the system (older name: `documentation.man.generateCaches`).
- `sudo mandb` can't fix it: the pages live in the read-only store.

**Remember:** `documentation.man.cache.enable`.
