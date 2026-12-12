# Answer: Run your own NixOS service on a schedule

```sh
systemd.services.report = {
  script = "echo report";
  startAt = "06:00";
};
```

- `startAt` on any `systemd.services.<name>` makes NixOS write a matching timer
  with `OnCalendar=` set to it.
- Modules wrap it under their own names: `dates` (`nix.gc`, `nix.optimise`,
  `system.autoUpgrade`), `interval` (`services.fstrim`,
  `services.zfs.autoScrub`).

**Remember:** `systemd.services.<n>.startAt` = a timer with that OnCalendar.
