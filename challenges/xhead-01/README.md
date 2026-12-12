# Answer: Add a header row in sqlite3 output

```sh
sqlite3 -csv -header shop.db 'select * from users' > users.csv
```

- sqlite3 prints no header in its default `list` and `csv` modes; `-header` (or
  `.headers on`) adds one, `-noheader` drops it from modes that have one
  (`-box`, `-table`, `-markdown`).
- Elsewhere the default is the other way round and the flag removes it: `ps
  --no-headers` (or `ps -o pid=`), `lvs --noheadings`, `systemctl --no-legend`,
  `lsblk -n`, `findmnt -n`, `ss -H`.

**Remember:** sqlite3 adds headers with `-header`; most tools drop them with `--no-headers`-like flags.
