# Answer: Shrink the journal

```sh
journalctl --vacuum-size=50M
```

- `--vacuum-size=50M` and `--vacuum-time=2weeks` delete old archived files. For a
  lasting limit, set `SystemMaxUse=` in `journald.conf`.

**Remember:** `journalctl --vacuum-size=` / `--vacuum-time=`.
