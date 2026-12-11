# Answer: Switch to a given generation

```sh
nix profile rollback --profile ./system --to 2
```

- Like a plain rollback, but to any generation, older or newer.
- Legacy: `nix-env -p system --switch-generation 2` (or `-G 2`).
- On NixOS, the boot menu lists them all; to make one current without
  rebooting, see the generation's `bin/switch-to-configuration switch`.

**Remember:** `nix profile rollback --to N` = switch to generation N.
