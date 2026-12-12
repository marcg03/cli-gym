# Answer: Send a signal to a service

```sh
systemctl kill -s USR1 dumper
```

- `systemctl kill` signals the service's processes without looking up PIDs.
  `--kill-whom=main` limits it to the main process.

**Remember:** `systemctl kill -s SIGNAL name`.
