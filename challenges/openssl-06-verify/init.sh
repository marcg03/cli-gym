openssl req -x509 -newkey ed25519 -nodes -keyout ca.key -out ca.pem -days 90 -subj /CN=GymCA 2>/dev/null
openssl req -x509 -newkey ed25519 -nodes -keyout other.key -out other.pem -days 90 -subj /CN=OtherCA 2>/dev/null
openssl req -x509 -newkey ed25519 -nodes -keyout a.key -out a.pem -days 90 -subj /CN=a.gym 2>/dev/null

for n in b c; do openssl req -new -newkey ed25519 -nodes -keyout $n.key -subj /CN=$n.gym -out $n.csr 2>/dev/null; done
openssl x509 -req -in b.csr -CA ca.pem -CAkey ca.key -days 30 -out b.pem 2>/dev/null
openssl x509 -req -in c.csr -CA other.pem -CAkey other.key -days 30 -out c.pem 2>/dev/null
rm -f *.csr *.key other.pem
