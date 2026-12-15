# Answer: Reach a site that has no DNS entry yet

```sh
curl -s --resolve blog.gym:8080:127.0.0.1 http://blog.gym:8080/ > out.txt
```

- The URL keeps the real name, so the Host header (and with HTTPS the SNI
  and certificate check) say `blog.gym`: the server picks the right site.
- `-H 'Host: blog.gym' http://127.0.0.1:8080/` works for plain HTTP but breaks
  TLS name checks. `--connect-to blog.gym:443:other:443` redirects to
  another host name instead of an address.

**Remember:** `--resolve HOST:PORT:ADDRESS` makes curl use that address for HOST.
