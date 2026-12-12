sqlite3 shop.db 'CREATE INDEX idx_orders_customer ON orders(customer_id);'
sqlite3 shop.db 'EXPLAIN QUERY PLAN SELECT * FROM orders WHERE customer_id = 1;' > out.txt
