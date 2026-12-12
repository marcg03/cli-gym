# Answer: Bring an interface up

```sh
ip -br link              # lab7 DOWN
ip link set lab7 up
ip link set lab7 down
```

- An interface that is down has no routes and sends nothing, even with an
  address.

**Remember:** `ip link set name up`.
