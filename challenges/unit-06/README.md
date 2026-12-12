# Answer: Run a one-time job as a service

```ini
[Service]
Type=oneshot
RemainAfterExit=yes
```

- `Type=oneshot` waits for the command to finish before counting the unit as
  started; `RemainAfterExit=yes` then keeps it `active`. Units that come after
  it wait for it.

**Remember:** one-time jobs: `Type=oneshot`, `RemainAfterExit=yes`.
