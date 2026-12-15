# Answer: Restart only the services that are running

```sh
systemctl try-restart alpha beta
```

- `restart` starts stopped units too; `try-restart` (`condrestart`) leaves
  them alone. Package updates use it so they don't start what you stopped.
- `reload-or-restart` reloads when the unit supports it, `try-reload-or-restart`
  only if running.

**Remember:** `systemctl try-restart` restarts units only if they are running.
