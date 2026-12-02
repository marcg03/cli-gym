# Answer: See whether a query uses an index

```sql
CREATE INDEX idx_orders_customer ON orders(customer_id);
EXPLAIN QUERY PLAN SELECT * FROM orders WHERE customer_id = 1;
```

- `SCAN orders` reads every row; `SEARCH orders USING INDEX ...` jumps to the
  matches. `EXPLAIN QUERY PLAN` shows which one a query gets.

**Remember:** `EXPLAIN QUERY PLAN`; SCAN vs SEARCH.
