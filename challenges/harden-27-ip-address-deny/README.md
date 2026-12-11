# Answer: Allow a service only localhost traffic

```sh
systemctl edit app       # in the editor, add:
#   [Service]
#   IPAddressDeny=any
#   IPAddressAllow=localhost
systemctl restart app
```

- An eBPF filter on the unit's cgroup: the allow list wins over the deny list.
  `any`, `localhost`, `link-local` and `multicast` are shortcuts for prefixes.
- Unlike `PrivateNetwork=`, the service keeps the machine's interfaces.

**Remember:** `IPAddressDeny=any` + `IPAddressAllow=localhost`.
