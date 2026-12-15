# Answer: List the listening TCP ports

```sh
ss -Hltn > out.txt
```

- Without `-n`, ss shows port names from /etc/services (`postgresql`).
- Recv-Q on a listening socket is the queue of connections waiting for
  accept(); Send-Q its maximum (the listen backlog).
- `-p` adds the process (needs root for other users' sockets). ss asks the
  kernel over netlink (sock_diag), faster than netstat reading /proc/net.

**Remember:** `ss -ltn`: listening (`-l`) TCP (`-t`) sockets, numeric (`-n`); `-H` drops the header.
