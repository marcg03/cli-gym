openssl req -x509 -newkey ed25519 -nodes -keyout site.key -out site.pem -days 90 -subj /CN=shop.gym 2>/dev/null
