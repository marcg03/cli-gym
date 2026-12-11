# Answer: Find what every build sandbox gets

```sh
nix config show sandbox-paths > out.txt
nix config show sandbox          # true
```

- `nix config show NAME` prints one setting as Nix sees it, after `nix.conf`,
  `NIX_CONFIG` and defaults (legacy: `nix show-config`). On NixOS, `/bin/sh`
  is a static busybox shell.

**Remember:** `nix config show sandbox-paths`.
