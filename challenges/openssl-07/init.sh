for k in k1 k2 k3; do openssl genpkey -algorithm ed25519 -out $k.key; done
openssl req -x509 -new -key k2.key -nodes -subj /CN=srv.gym -days 30 -out server.pem 2>/dev/null
