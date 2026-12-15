for c in certs/*.pem; do
  openssl x509 -in "$c" -noout -checkend 2592000 > /dev/null || echo "$c"
done > out.txt
