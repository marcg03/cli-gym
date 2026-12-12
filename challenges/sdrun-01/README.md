# Answer: Run a command as a transient service

```sh
systemd-run -P -q -E PATH "$@"
```

- `-P` (`--pipe --wait`) connects the service's stdin, stdout and stderr to
  yours and returns its exit status. `-q` hides "Running as unit...".
- A service starts with systemd's environment, not yours: `-E NAME` copies one
  variable (`-E NAME=VALUE` sets it). On NixOS `PATH` would hold only systemd.

**Remember:** `systemd-run -P -q -E PATH cmd`.
