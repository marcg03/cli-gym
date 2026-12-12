# Answer: Run a service as your own user

```sh
mkdir -p ~/.config/systemd/user
printf '[Service]\nExecStart=/run/current-system/sw/bin/sleep infinity\n' > ~/.config/systemd/user/nap.service
systemctl --user start nap
```

- `--user` talks to your own service manager, which runs while you're logged in.
  User units live in `~/.config/systemd/user`.
- Every systemctl and journalctl command works with `--user`.

**Remember:** `systemctl --user ...` for your own units.
