# Answer: Find what port a service listens on

```sh
ss -Hltnp | grep "pid=$(systemctl show -p MainPID --value web)," | awk '{ print $4 }' | sed 's/.*://' > out.txt
ss -ltnp       # listening (-l) TCP (-t) sockets, numeric (-n), with processes (-p)
```

```
LISTEN 0  5  0.0.0.0:8731  0.0.0.0:*  users:(("python3",pid=402,fd=3))
```

- `-u` for UDP, `-a` for all states, `-4`/`-6`. `ss -tnp state established` for live
  connections.
- `0.0.0.0` or `*` listens on every address, `127.0.0.1` only locally: a common
  reason a service "works on the server but not from outside".

**Remember:** `ss -ltnp`.
