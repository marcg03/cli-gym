# Answer: Copy permissions from another file

```sh
chmod --reference=old.sh new.sh
```

- `--reference` copies the mode of FILE. `chown --reference` and
  `touch -r` do the same for owner and timestamps.

**Remember:** `chmod --reference=FILE`.
