# Answer: Deduplicate on every build

```nix
nix.settings.auto-optimise-store = true;
```

- It writes `auto-optimise-store = true` to /etc/nix/nix.conf. Builds get a bit
  slower; `nix.optimise.automatic = true;` instead runs `nix store optimise` on
  a timer.
- Neither touches what is already there: on your own machine, run
  `nix store optimise` once.

**Remember:** `nix.settings.auto-optimise-store = true;`
