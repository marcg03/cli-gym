# Answer: Unpack only one file

```sh
tar -xf backup.tar backup/etc/app.conf
```

- Paths after the archive name pick what to extract. They must match the stored
  paths exactly, as `tar -tf` shows them.
- `--wildcards '*.conf'` picks by pattern.

**Remember:** `tar -xf archive.tar path/in/archive`.
