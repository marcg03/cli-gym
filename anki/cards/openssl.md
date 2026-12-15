# openssl

## subcommands
Which openssl subcommands do you use for what?
---
`genpkey` make keys, `pkey` read/convert keys, `req` requests and
self-signed certificates, `x509` read/sign certificates, `verify` check
chains, `s_client`/`s_server` TLS test client and server, `pkcs12` bundles,
`dgst` hashes and signatures, `enc` symmetric encryption, `rand` random
bytes, `crl`, `ocsp`, `list`, `speed`. `openssl help CMD` / `man openssl-CMD`.

## pem-der
PEM vs DER?
---
DER is the binary ASN.1 encoding of a key or certificate. PEM is DER in
base64 between `-----BEGIN X-----` / `-----END X-----` lines, and can hold
several objects in one file (a chain). `-inform`/`-outform DER|PEM` convert.
`.crt`/`.cer` can be either: look inside.

## key-formats (medium)
What do the PEM headers of private keys tell you?
---
`BEGIN PRIVATE KEY`: PKCS#8, any algorithm (OpenSSL 3 default).
`BEGIN ENCRYPTED PRIVATE KEY`: PKCS#8 with a passphrase. `BEGIN RSA PRIVATE
KEY` / `BEGIN EC PRIVATE KEY`: older algorithm-specific forms (PKCS#1, SEC1).
`BEGIN OPENSSH PRIVATE KEY` is ssh's own format, not openssl's.

## pkcs12
What is a PKCS#12 file?
---
`.p12` / `.pfx`: one password-protected file with a private key, its
certificate and optionally the chain. Used by browsers, Windows, Java.
Make: `pkcs12 -export -in cert.pem -inkey key.pem -out x.p12`. Read:
`pkcs12 -in x.p12 -nokeys` (certificates) or `-nocerts -noenc` (key).

## genpkey
How do you generate private keys with openssl?
---
`openssl genpkey -algorithm ed25519 -out k.pem`, `-algorithm RSA -pkeyopt
rsa_keygen_bits:3072`, `-algorithm EC -pkeyopt ec_paramgen_curve:P-256`.
Add `-aes-256-cbc` to encrypt it with a passphrase. Old commands `genrsa`
and `ecparam -genkey` still work.

## x509-read
How do you look inside a certificate?
---
`openssl x509 -in c.pem -noout -text` (everything), or pick fields:
`-subject`, `-issuer`, `-dates` (`-enddate`), `-serial`, `-fingerprint
-sha256`, `-pubkey`, `-ext subjectAltName,keyUsage`. `-noout` stops it from
also printing the PEM.

## x509-fields (medium)
Which certificate fields matter most?
---
Subject (who), Issuer (who signed), Validity (notBefore/notAfter), the
public key, and extensions: subjectAltName (DNS and IP names clients check),
basicConstraints (CA:TRUE for CAs), keyUsage / extendedKeyUsage (serverAuth,
clientAuth), Authority/Subject Key Identifier (link the chain).

## san (react)
Your certificate has `CN=shop.gym` but browsers say the name doesn't match.
Why?
---
Clients check subjectAltName, not the CN (browsers have ignored the CN for
years). Put every name in the SAN: `-addext
'subjectAltName=DNS:shop.gym,DNS:www.shop.gym,IP:10.0.0.5'` when creating the
request or certificate.

## req
What does `openssl req` do?
---
Creates certificate signing requests (CSRs): `openssl req -new -key k.pem
-subj /CN=shop.gym -out shop.csr` (or `-newkey ed25519 -noenc -keyout k.pem`
to make the key too). With `-x509` it signs the result itself: a
self-signed certificate (`-days 365`). `req -in x.csr -noout -text -verify`
inspects one.

## sign-csr (medium)
How do you sign a CSR with your own CA?
---
`openssl x509 -req -in shop.csr -CA ca.pem -CAkey ca.key -days 90 -out
shop.pem`, adding `-copy_extensions copy` to keep the CSR's SANs (or
`-extfile ext.cnf`). OpenSSL 3 also has `req -x509 -CA ca.pem -CAkey
ca.key`. For a real CA with records, `openssl ca`.

## chain (medium)
How does certificate chain verification work?
---
Each certificate is signed by its issuer's key, up to a root the client
already trusts (its trust store). Servers send their leaf plus
intermediates; the root stays out. Verification checks signatures, dates,
names, CA flags and key usages along the chain.

## verify
How do you check a certificate chain with openssl?
---
`openssl verify -CAfile root.pem -untrusted intermediates.pem leaf.pem`
prints `leaf.pem: OK`. `-CApath DIR` uses a hashed folder; with neither it
uses the system store. Errors name the problem: `unable to get local issuer
certificate` (missing intermediate or root), `certificate has expired`.

## s-client
How do you inspect a live TLS server with openssl?
---
`openssl s_client -connect host:443 -servername host < /dev/null`: handshake
details, the chain, the verify result. `-showcerts` prints every
certificate, `-brief` a summary, `-tls1_2`/`-tls1_3` force a version,
`-starttls smtp|imap|postgres` upgrades plain protocols, `-alpn h2` tests
ALPN. Pipe it into `openssl x509 -noout -dates` to read the leaf.

## sni (react)
`s_client -connect 10.0.0.5:443` shows the wrong certificate. Why?
---
Servers hosting several names pick the certificate by SNI, the name the
client sends in the handshake. Connecting to an address, s_client sends
none (or not the one you meant): add `-servername shop.gym`.

## s-server (medium)
What is `openssl s_server` for?
---
A minimal TLS server for tests: `openssl s_server -accept 8443 -cert c.pem
-key k.pem -www` (answers HTTP with a status page). `-cert2/-key2
-servername` serves a second certificate by SNI. Pair it with `s_client` or
curl to debug clients.

## key-match (medium)
How do you check that a key belongs to a certificate?
---
Compare the public keys: `openssl x509 -in c.pem -noout -pubkey` and
`openssl pkey -in k.pem -pubout` must print the same (hash both with
sha256sum). The old RSA-only way compared `-modulus` output.

## checkend
How do you test in a script whether a certificate expires soon?
---
`openssl x509 -in c.pem -noout -checkend 2592000`: exit 0 if it is still
valid in 30 days (2592000 s), 1 if it expires within that time. Combine with
`s_client` for a remote check. Dates in the certificate are UTC.

## dgst
What does `openssl dgst` do?
---
Hashes (`openssl dgst -sha256 file`, `-r` for sha256sum-style output) and
signs or verifies with keys: `-sign key.pem -out f.sig f`, `-verify pub.pem
-signature f.sig f` (`Verified OK`, exit 0). For Ed25519 use `openssl pkeyutl
-sign -rawin`. `-hmac KEY` computes HMACs.

## enc (react)
What are the traps of `openssl enc` for encrypting files?
---
Without `-pbkdf2` (and a high `-iter`) it derives the key with one MD5 round:
easy to brute-force. CBC modes give no integrity (an attacker can flip bits
unnoticed), and AEAD modes like GCM aren't supported by `enc`. For files,
prefer `age` or `gpg`; `enc` is for compatibility.

## rand
How do you make random secrets with openssl?
---
`openssl rand -hex 32` (64 hex digits), `-base64 32`, `-out file N` raw
bytes. It uses OpenSSL's CSPRNG seeded from the kernel (getrandom), fit for
keys and tokens.

## trust-store (medium)
Where do openssl and other tools find trusted root certificates?
---
In the system bundle, usually `/etc/ssl/certs/ca-certificates.crt`
(Debian) or `/etc/pki/tls/certs/ca-bundle.crt` (Fedora). Add a CA with
`update-ca-certificates` / `update-ca-trust`, on NixOS with
`security.pki.certificateFiles`. `SSL_CERT_FILE` / `SSL_CERT_DIR` override
it for OpenSSL-based programs. `openssl version -d` shows its directory.

## hashes (medium)
Which hash algorithms are still fine, and which aren't?
---
Fine: SHA-256, SHA-512, SHA-3, BLAKE2. Broken for collisions (don't use for
signatures or certificates): MD5, SHA-1. They are still around as
non-security checksums. For passwords use slow KDFs (argon2, scrypt,
bcrypt), never a plain hash.

## conf (hard)
What is `openssl.cnf` used for?
---
Defaults and sections for `req` (distinguished name prompts, extensions via
`-extensions`/`-config`), `ca` (database, policies), and provider/engine
loading (e.g. FIPS, legacy algorithms). `OPENSSL_CONF` points to another
file; `openssl version -d` shows the default directory.
