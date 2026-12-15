pkill -f 's_server -accept 8443' 2>/dev/null || true
mkdir -p /tmp/tls
for s in default.gym www.gym; do
  openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-256 -noenc -keyout "/tmp/tls/$s.key" \
    -out "/tmp/tls/$s.pem" -days 30 -subj "/CN=$s" 2>/dev/null
done
nohup openssl s_server -accept 8443 -cert /tmp/tls/default.gym.pem -key /tmp/tls/default.gym.key \
  -cert2 /tmp/tls/www.gym.pem -key2 /tmp/tls/www.gym.key -servername www.gym -www -quiet > /dev/null 2>&1 < /dev/null &
sleep 0.5
