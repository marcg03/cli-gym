# Answer: Look up a host name

```sh
getent hosts cache.internal     # 10.4.0.9  cache.internal
getent ahosts example.org       # every address, IPv4 and IPv6
```

- `getent` resolves the way programs do: `/etc/hosts`, then DNS, per
  `/etc/nsswitch.conf`. `dig` and `host` ask DNS only.

**Remember:** `getent hosts name`.
