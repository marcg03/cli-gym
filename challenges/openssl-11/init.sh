mkdir -p certs
for c in api:5 mail:20 shop:45 vpn:400 db:29; do
  openssl req -x509 -newkey ec -pkeyopt ec_paramgen_curve:P-256 -noenc -keyout /dev/null \
    -out "certs/${c%%:*}.pem" -days "${c##*:}" -subj "/CN=${c%%:*}.gym" 2>/dev/null
done
