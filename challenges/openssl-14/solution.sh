openssl x509 -req -in shop.csr -CA ca.pem -CAkey ca.key -days 90 -out shop.pem 2>/dev/null
