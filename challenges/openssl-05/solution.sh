openssl x509 -in site.pem -noout -ext subjectAltName | tail -n +2 | sed 's/^ *//' > out.txt
