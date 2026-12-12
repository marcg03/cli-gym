# Answer: Schedule TRIM and store optimisation in NixOS

```sh
services.fstrim = { enable = true; interval = "Sun 03:00"; };
nix.optimise = { automatic = true; dates = [ "Sun 03:00" ]; };
```

- Same idea, different names: most services switch on with `enable`, but
  `nix.gc` and `nix.optimise` use `automatic`. Schedules are `interval` in
  `services.fstrim` and `services.btrfs.autoScrub`, `dates` in `nix.gc`,
  `nix.optimise` and `system.autoUpgrade` (which uses `enable`), and `startAt`
  on a plain `systemd.services.<name>`.
- A wrong name fails evaluation with "The option ... does not exist".

**Remember:** fstrim: `enable` + `interval`; nix.optimise and nix.gc: `automatic` + `dates`.
