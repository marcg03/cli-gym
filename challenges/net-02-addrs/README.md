# Answer: Find an interface's address

```sh
ip addr           # every address of every interface
ip -br addr       # one line each: lab7 UNKNOWN 10.77.3.14/24
ip addr show lab7
```

- `/24` is the prefix length: how much of the address is the network.

**Remember:** `ip addr`, `ip -br addr`.
