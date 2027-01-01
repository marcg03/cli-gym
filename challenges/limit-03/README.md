# Answer: Run a command that may start too many processes

```sh
systemd-run --scope -p TasksMax=50 ./build.sh
```

- Kernel: the next `fork` over the limit fails with `Resource temporarily unavailable`.
  Nothing is killed.
- `ulimit -u 50` counts all the processes of your user, everywhere, so it
  would fail at once if you already have 50.

**Remember:** `TasksMax=` counts this group only, `ulimit -u` the whole user.
