# Answer: Keep a user's services after logout

```sh
loginctl enable-linger alice
ls /var/lib/systemd/linger/        # alice
loginctl list-users                # LINGER yes
```

- Without lingering, a user's systemd manager (and their `--user` services, tmux
  sessions started from it, podman containers) stops at their last logout.
- `loginctl` also lists sessions (`list-sessions`, `session-status`), seats, and
  kills sessions (`terminate-session`).

**Remember:** `loginctl enable-linger user`.
