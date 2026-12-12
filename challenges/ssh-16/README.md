# Answer: Expose a local port on a server

```sh
ssh -f -N -R 9100:127.0.0.1:7000 ops@localhost
```

- `-R REMOTEPORT:HOST:PORT` is the reverse: the server listens, and connections
  come back through ssh to HOST:PORT on your side. Remote ports bind to the
  server's loopback unless sshd sets `GatewayPorts`.

**Remember:** `ssh -R remote:host:port`.
