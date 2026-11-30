CREATE TABLE customers (id INTEGER PRIMARY KEY, name TEXT, city TEXT);
CREATE TABLE orders (id INTEGER PRIMARY KEY, customer_id INTEGER REFERENCES customers(id), total REAL, placed TEXT);
INSERT INTO customers VALUES (1,'Ana','Lisbon'),(2,'Bo','Porto'),(3,'Cy','Lisbon'),(4,'Dee','Faro');
INSERT INTO orders VALUES (1,1,20.5,'2026-11-01'),(2,1,13.0,'2026-11-03'),(3,2,99.9,'2026-11-04'),(4,3,5.25,'2026-11-10'),(5,1,40.0,'2026-11-12');
