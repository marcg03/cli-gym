# Answer: Fix a name that ignores /etc/hosts

```sh
grep hosts /etc/nsswitch.conf       # hosts: dns   <- files is missing
sed -i 's/^hosts:.*/hosts: files dns/' /etc/nsswitch.conf
getent hosts db.internal
```

- `/etc/hosts` is only read if `files` is on the `hosts:` line. The order matters
  too: `files` first lets it override DNS.
- Other modules there: `myhostname`, `mdns4_minimal` (Avahi `.local` names),
  `resolve` (systemd-resolved).
- glibc may ask a cache daemon (nscd, nsncd on NixOS) instead of reading the file
  itself: after changing `nsswitch.conf`, `systemctl restart nscd`.
- `dig` and `nslookup` ask DNS directly and skip NSS: they never see `/etc/hosts`.
  Test with `getent hosts`.

**Remember:** a name that resolves in one tool and not another: `/etc/nsswitch.conf`.
