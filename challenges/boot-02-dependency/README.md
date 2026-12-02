# Answer: Start a service whose dependency fails

```sh
systemctl status app        # inactive (dead) ... Dependency failed for app.service
systemctl list-dependencies app
systemctl status db         # failed: db: /etc/db.conf missing
touch /etc/db.conf
systemctl start app         # starts db first
```

- `Requires=` stops a unit from starting when its dependency fails; `Wants=` would
  start it anyway. `After=` only sets the order.
- "Dependency failed" is never the real error: follow the chain with
  `list-dependencies` and `systemctl --failed` to the unit that failed first.

**Remember:** "Dependency failed": `systemctl --failed`, fix the first one.
