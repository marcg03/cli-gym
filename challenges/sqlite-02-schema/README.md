# Answer: See how a table is defined

```sh
sqlite3 shop.db '.schema orders' > out.txt
```

- `.schema` without a name prints every table and index.

**Remember:** `.schema table`.
