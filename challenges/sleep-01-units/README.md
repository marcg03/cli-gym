# Answer: Give sleep a duration with units

```sh
sleep 1h 30m
```

- GNU sleep takes several numbers and sums them, each with an optional unit
  `s`, `m`, `h` or `d` (seconds by default), fractions allowed: `sleep 1.5h`
  works too. `sleep infinity` never ends.
- timeout reads the same grammar, for one number only: `timeout 1.5m cmd`.

**Remember:** `sleep 1h 30m` (separate arguments, summed).
