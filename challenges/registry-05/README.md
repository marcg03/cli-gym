# Answer: Read a locked revision

```sh
nix flake metadata --json | jq -r .locks.nodes.helpers.locked.rev > out.txt
```

- `nix flake metadata` shows each input with its locked revision; `--json`
  gives the whole lock. `helpers` has newer commits, but the lock still says
  which one you get.
- On your config: `nix flake metadata ~/nix-config` tells you which nixpkgs
  your system is built from.

**Remember:** `nix flake metadata` = what the lock pins.
