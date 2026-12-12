# Answer: Make a self-signed certificate

```sh
openssl req -x509 -newkey rsa:2048 -nodes -keyout cert.key -out cert.pem \
  -days 30 -subj /CN=gym.local -addext subjectAltName=DNS:gym.local
```

- `-x509` makes a certificate instead of a signing request, `-nodes` leaves the
  key unencrypted, `-subj` skips the questions. Browsers check
  `subjectAltName`, not the CN.

**Remember:** `openssl req -x509 -newkey ... -nodes -subj -days`.
