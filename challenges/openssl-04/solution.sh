openssl x509 -in site.pem -noout -enddate | cut -d= -f2 > out.txt
