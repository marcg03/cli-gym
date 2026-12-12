# Answer: Search a compressed file

```sh
zcat app.log.gz | grep ERROR > out.txt
```

- `zcat` prints a .gz file uncompressed, and `zgrep`, `zless` and `zdiff` work
  on .gz files directly.
- Rotated logs like `/var/log/syslog.2.gz` are read this way.

**Remember:** `zcat file.gz`, `zgrep pattern file.gz`.
