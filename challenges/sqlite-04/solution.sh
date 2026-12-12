sqlite3 shop.db 'SELECT c.name, SUM(o.total) AS t FROM customers c JOIN orders o ON o.customer_id = c.id GROUP BY c.id ORDER BY t DESC;' > out.txt
