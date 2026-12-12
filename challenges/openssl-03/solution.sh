openssl req -x509 -newkey rsa:2048 -nodes -keyout cert.key -out cert.pem -days 30 -subj /CN=gym.local -addext subjectAltName=DNS:gym.local 2>/dev/null
