# Answer: Give a program a capability

```sh
setcap cap_net_bind_service=ep /root/server
getcap /root/server
setcap -r /root/server            # remove them
```

- Ports below 1024 need `CAP_NET_BIND_SERVICE`. Other common ones: `CAP_NET_RAW`
  (ping, packet capture), `CAP_NET_ADMIN` (interfaces, firewall), `CAP_SYS_ADMIN`
  (almost root), `CAP_DAC_OVERRIDE` (ignore file permissions).
- Copying or rewriting the file drops its capabilities.

**Remember:** `setcap cap_name=ep file`.
