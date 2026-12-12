# Answer: Keep the working folder in a transient service

```sh
systemd-run -P -q -E PATH --same-dir "$@"
```

- `--same-dir` (`-d`) sets `WorkingDirectory=` to the current folder;
  `-p WorkingDirectory=/srv` picks another.

**Remember:** `--same-dir`.
