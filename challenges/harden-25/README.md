# Answer: Allow a service only local sockets

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   RestrictAddressFamilies=AF_UNIX
systemctl restart app
```

- A seccomp filter on `socket()`: other families fail with `EAFNOSUPPORT`
  ("Address family not supported by protocol"). A web service would list
  `AF_UNIX AF_INET AF_INET6`; `none` forbids all.

**Remember:** `RestrictAddressFamilies=AF_UNIX`.
