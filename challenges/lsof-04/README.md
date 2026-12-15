# Answer: Find the process listening on a port

```sh
lsof -t -iTCP:8080 -sTCP:LISTEN > out.txt
```

- `lsof -i :8080` also lists clients connected to 8080 and the server's
  accepted connections: every socket with 8080 at either end.
- `-s TCP:LISTEN` (or `ESTABLISHED`, `^LISTEN` to exclude) filters by state.
- Add `-n -P` when you read the output: no DNS lookups, numeric ports.
- The socket table is the kernel's (`/proc/net/tcp`); `ss -ltnp` reads it too.

**Remember:** `-iTCP:PORT -sTCP:LISTEN`: TCP sockets on that port in the LISTEN state.
