openssl req -x509 -newkey ed25519 -nodes -keyout site.key -out site.pem -days 90 -subj /CN=shop.gym -addext subjectAltName=DNS:shop.gym,DNS:www.shop.gym,DNS:api.shop.gym 2>/dev/null
