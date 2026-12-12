# Answer: Join two tables

```sql
sqlite3 shop.db 'SELECT c.name, SUM(o.total) AS t
  FROM customers c JOIN orders o ON o.customer_id = c.id
  GROUP BY c.id ORDER BY t DESC;' > out.txt
```

- An inner `JOIN` keeps only rows with a match; `LEFT JOIN` keeps every
  customer. The default output separates columns with `|`.

**Remember:** `JOIN ... ON`, `GROUP BY`, `LEFT JOIN` keeps all.
