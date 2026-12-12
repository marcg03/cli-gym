# Answer: Name an nsjail's host

```sh
nsjail -Mo -Q -c / -E PATH -H box -- "$@"
```

- `-H NAME` (`--hostname`) sets the name in its UTS namespace (default
  `NSJAIL`). `-D DIR` (`--cwd`) sets its starting folder (default `/`).

**Remember:** `-H NAME`.
