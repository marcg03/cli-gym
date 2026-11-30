c=$(openssl x509 -in server.pem -noout -pubkey); for k in k1.key k2.key k3.key; do if [ "$(openssl pkey -in $k -pubout)" = "$c" ]; then echo $k; fi; done > out.txt
