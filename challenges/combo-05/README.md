# Answer: Free a port that is still taken

```sh
kill $(lsof -t -i :8080 -s TCP:LISTEN)
```

- `lsof -i :8080` lists every socket with 8080 at either end: the listener and every client connected to it. `kill $(lsof -t -i :8080)` would also kill the client `probe` here.
- `-s TCP:LISTEN` keeps only sockets in that state; `-t` prints PIDs for `kill`.
- `fuser -k 8080/tcp` (psmisc) kills the processes using local port 8080, which also spares outgoing clients. `ss -ltnp 'sport = :8080'` shows the listener's PID too.
- Ports and socket states live in the kernel; lsof reads them from `/proc/net/tcp` and `/proc/PID/fd`.

**Remember:** `kill $(lsof -t -i :PORT -s TCP:LISTEN)`: lsof `-i :PORT` matches either end of a connection, so limit it to the listening socket.
