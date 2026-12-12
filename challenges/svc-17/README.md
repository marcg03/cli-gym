# Answer: Get a service's main PID

```sh
systemctl show -p MainPID --value greeter > out.txt
```

- `systemctl status` shows it as `Main PID:`. `show -p NAME --value` prints just
  one property, for scripts.

**Remember:** `systemctl show -p MainPID --value name`.
