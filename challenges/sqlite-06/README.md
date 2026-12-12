# Answer: See whether a query uses an index

```sql
sqlite3 shop.db 'CREATE INDEX idx_orders_customer ON orders(customer_id);'
sqlite3 shop.db 'EXPLAIN QUERY PLAN SELECT * FROM orders WHERE customer_id = 1;' > out.txt
```

- `SCAN orders` reads every row; `SEARCH orders USING INDEX ...` jumps to the
  matches. `EXPLAIN QUERY PLAN` shows which one a query gets.

**Remember:** `EXPLAIN QUERY PLAN`; SCAN vs SEARCH.
