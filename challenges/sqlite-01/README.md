# Answer: List the tables

```sh
sqlite3 shop.db .tables > out.txt
```

- Dot commands are sqlite3's own: `.tables`, `.schema`, `.headers on`,
  `.mode`, `.quit`. They can follow the file name on the command line.

**Remember:** `sqlite3 file .tables`.
