# Answer: Start a sandbox with a clean environment

```sh
bwrap --ro-bind / / --dev /dev --clearenv --setenv PATH "$PATH" "$@"
```

- The sandbox inherits the caller's environment (tokens, `SSH_AUTH_SOCK`...)
  unless cleared. `--setenv VAR VALUE` and `--unsetenv VAR` adjust it.

**Remember:** `--clearenv --setenv PATH "$PATH"`.
