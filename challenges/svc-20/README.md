# Answer: Reload a service without restarting it

```sh
echo 'hello world' > greeter.conf
systemctl reload greeter
```

- `reload` runs the unit's `ExecReload=`, usually a SIGHUP, so the program
  rereads its config and keeps running: no dropped connections.
- `reload-or-restart` reloads if the unit supports it, otherwise restarts.

**Remember:** `reload` keeps the process, `restart` replaces it.
