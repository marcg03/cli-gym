# Answer: Blacklist a module

```sh
echo 'blacklist dummy' > /etc/modprobe.d/no-dummy.conf
ip link add d0 type dummy     # now fails: Unknown device type
```

- The kernel asks for a module by an alias (here `rtnl-link-dummy`, for a
  device it needs a driver for). `blacklist` makes modprobe ignore those aliases.
- `modprobe dummy` by name still works. To block that too:
  `install dummy /bin/false` (NixOS: `/run/current-system/sw/bin/false`).

**Remember:** `blacklist name` in `/etc/modprobe.d/` stops automatic loading only.
