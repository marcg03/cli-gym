# Answer: Limit all the processes of one user

```sh
systemctl set-property user-1000.slice MemoryMax=300M
```

- systemd: each logged-in user gets a slice `user-UID.slice` inside `user.slice`. It
  holds a scope per login (`session-3.scope`) and the user's own services
  (`user@1000.service`).
- `ulimit` can't do this: its limits are per process, not for the total.

**Remember:** `user-UID.slice` holds all that a user runs.
