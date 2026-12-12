# Answer: Reach a server-only port through a tunnel

```sh
ssh -f -N -L 8080:127.0.0.1:9000 ops@localhost
curl localhost:8080
```

- `-L LOCALPORT:HOST:PORT` listens on your side and connects to HOST:PORT *as
  seen from the server*, so `127.0.0.1` there means the server itself. `-N` no
  command, `-f` go to the background. Here both ends are the same VM.

**Remember:** `ssh -L local:host:port` (host as the server sees it).
