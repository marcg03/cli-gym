# Answer: Load a CSV file into a table

```sh
sqlite3 shop.db '.import --csv cities.csv cities'
```

- If the table doesn't exist, the first line becomes the column names. If it
  does, `--skip 1` skips the header.

**Remember:** `.import --csv file table`.
