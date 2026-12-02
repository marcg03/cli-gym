sqlite3 -header -csv shop.db "SELECT name, city FROM customers WHERE city = 'Lisbon';" > out.txt
