# Answer: Browse through a server with a SOCKS proxy

```sh
ssh -f -N -D 1080 ops@localhost
curl --socks5-hostname localhost:1080 http://127.0.0.1:9000/
```

- `-D PORT` is a dynamic forward: a SOCKS5 proxy whose connections leave from
  the server. `--socks5-hostname` also resolves names on the server side.

**Remember:** `ssh -D 1080` = SOCKS proxy.
