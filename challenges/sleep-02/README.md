# Answer: sleep rejects a duration

```sh
sleep 1h 30m
```

- Each argument of sleep is one number with one unit; it sums the arguments.
  `1h30m` is not a number with a unit. (systemd's `1h30min` grammar allows
  it; sleep's doesn't.) `sleep 1.5h` works too.

**Remember:** `sleep 1h 30m`, not `1h30m`.
