# Answer: Run a query and get CSV

```sh
sqlite3 -header -csv shop.db "SELECT name, city FROM customers WHERE city = 'Lisbon';" > out.txt
```

- Output modes: `-csv`, `-json`, `-line`, `-column`, `-box`, `-markdown`.
  `-header` adds column names.

**Remember:** `sqlite3 -header -csv db 'SQL'`.
