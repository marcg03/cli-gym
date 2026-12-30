# Answer: Run a one-off command in a slice

```sh
systemd-run --unit job --slice batch.slice sleep 1000
```

- systemd: it creates `batch.slice` on the spot, with no limits, and removes it once
  it's empty.
- With `--scope`, your own terminal runs the command, but its processes still go
  into the slice.

**Remember:** `systemd-run --slice NAME`.
