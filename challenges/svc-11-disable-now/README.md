# Answer: Disable and stop in one command

```sh
systemctl disable --now telemetry
```

- `disable` removes the boot links. `--now` also stops it.

**Remember:** `systemctl disable --now name`.
