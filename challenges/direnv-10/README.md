# Answer: Require a variable from your shell

```sh
sed -i '1i strict_env\nenv_vars_required AWS_PROFILE' proj/.envrc
direnv allow proj
```

- `env_vars_required VAR...` logs an error for each unset or empty one and
  returns 1, which stops the load only under `strict_env`; without it the
  rest of the file still runs.
- Other stdlib helpers: `has CMD` (is it on PATH), `log_status` /
  `log_error` (print as `direnv: ...`).

**Remember:** `strict_env` + `env_vars_required VAR`.
