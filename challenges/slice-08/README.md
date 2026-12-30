# Answer: Stop everything in a slice

```sh
systemctl stop batch.slice
```

- systemd: a unit requires the slice it's in, so stopping the slice stops
  its units first, each one cleanly, with its own `ExecStop=`.
- Starting the slice again doesn't bring them back.

**Remember:** `systemctl stop NAME.slice` stops all its units.
