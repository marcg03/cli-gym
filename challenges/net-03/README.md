# Answer: Read the routing table

```sh
ip route show 172.30.0.0/16 | awk '{ print $3 }' > out.txt
# 10.77.3.0/24 dev lab7 proto kernel scope link src 10.77.3.14
# 172.30.0.0/16 via 10.77.3.1 dev lab7
```

- Each line: a destination, then `via` a gateway (another machine that forwards
  it) or directly on a `dev`. `default` matches everything else.

**Remember:** `ip route`.
