# Answer: Read where names are looked up

```sh
grep -v '^#' /etc/nsswitch.conf
# passwd: files systemd
# hosts:  mymachines files myhostname dns
```

- Each database (users, groups, hosts...) lists its sources, tried in order:
  `files` the files in `/etc`, `dns`, `myhostname`, `systemd`, `ldap`, `sss`.

**Remember:** `/etc/nsswitch.conf`.
