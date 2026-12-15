openssl s_client -connect 127.0.0.1:8443 -servername www.gym < /dev/null 2>/dev/null | openssl x509 -noout -subject > out.txt
