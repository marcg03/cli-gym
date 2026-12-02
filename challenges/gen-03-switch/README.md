# Answer: Switch to a given generation

```sh
nix-env -p system --switch-generation 2     # or -G 2
```

- Like `--rollback`, but to any generation, older or newer.
- On NixOS, the boot menu lists them all; to make one current without
  rebooting, see the generation's `bin/switch-to-configuration switch`.

**Remember:** `-G N` = switch to generation N.
