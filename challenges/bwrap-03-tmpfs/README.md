# Answer: Give a sandbox an empty /tmp

```sh
bwrap --ro-bind / / --dev /dev --tmpfs /tmp "$@"
```

- `--tmpfs DIR` mounts an empty tmpfs: a scratch space that vanishes with the
  sandbox, and hides what was there.

**Remember:** `--tmpfs /tmp`.
