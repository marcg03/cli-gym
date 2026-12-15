# Answer: Undo local changes to a unit

```sh
systemctl revert greeter
systemctl restart greeter
```

- It removes `UNIT.d/` drop-ins in /etc and /run, a copy in /etc that
  overrides a vendor unit (under /usr or the Nix store), and unmasks it.
  A unit that only exists in /etc stays.
- `systemctl cat UNIT` shows each file that makes up the unit;
  `systemd-delta` lists every override on the system.

**Remember:** `systemctl revert UNIT` deletes its drop-ins (and overriding copies) and reloads.
