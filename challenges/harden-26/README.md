# Answer: Cut a service off the network

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   PrivateNetwork=yes
systemctl restart app
```

- A new network namespace with only `lo`. Unix sockets on the file system still
  work. `JoinsNamespaceOf=` lets two services share one.

**Remember:** `PrivateNetwork=yes`.
