# Answer: List the timers

```sh
systemctl show -p Unit --value nightly.timer > out.txt
systemctl list-timers
```

- `list-timers` shows each timer, when it runs next and last, and the unit it
  activates. `--all` includes inactive timers.
- By default a timer starts the service with its own name; `Unit=` changes that.

**Remember:** `systemctl list-timers`.
