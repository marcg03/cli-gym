openssl verify -CAfile root.pem -untrusted inter.pem leaf.pem > out.txt
