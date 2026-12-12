# Answer: Follow a log live

```sh
journalctl -f -u chatty
```

- `-f` keeps printing new entries, like `tail -f`. Flags combine: `-fu chatty`.

**Remember:** `journalctl -fu name`.
