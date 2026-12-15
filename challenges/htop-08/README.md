# Answer: Open htop without the power to change anything

```sh
htop --readonly
```

- `--readonly` disables kill, nice, affinity and the like: safe for a
  shared screen or a monitoring login.
- htop as root also drops the Linux capabilities it doesn't need
  (`--drop-capabilities`, `basic` by default).

**Remember:** `htop --readonly`.
