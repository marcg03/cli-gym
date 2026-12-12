# Answer: Read one value from a flake

```sh
nix eval --raw .#nixosConfigurations.hetzner-cx23.config.system.configurationRevision > out.txt
```

- `.#<path>` is any attribute path in the flake's outputs, not only packages.
  `nix build .#nixosConfigurations.<host>.config.system.build.isoImage` builds
  an installer ISO the same way.
- `--raw` prints a string without quotes; `--json` prints any value as JSON.

**Remember:** `nix eval --raw .#nixosConfigurations.<host>.config.<option>`.
