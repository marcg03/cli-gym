# Answer: Run a one-off service as a user

```sh
systemd-run -P -q -E PATH --uid=nobody "$@"
```

- `--uid=` and `--gid=` are short for `-p User=` and `-p Group=`.

**Remember:** `systemd-run --uid=USER`.
