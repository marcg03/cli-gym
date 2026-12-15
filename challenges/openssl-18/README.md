# Answer: See which certificate a server sends for a name

```sh
openssl s_client -connect 127.0.0.1:8443 -servername www.gym < /dev/null 2>/dev/null \
  | openssl x509 -noout -subject > out.txt
```

- Without `-servername`, s_client (connecting to an address) sends no SNI and
  gets the default certificate. `< /dev/null` makes it quit after the
  handshake.
- `-showcerts` prints the whole chain, `-brief` a summary, `-verify_return_error`
  fails on bad chains, `-starttls smtp` for mail servers.

**Remember:** `openssl s_client -connect HOST:PORT -servername NAME` sends SNI, so the server picks that site.
