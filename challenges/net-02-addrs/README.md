# Answer: Find an interface's address

```sh
ip -4 -o addr show lab7 | awk '{ print $4 }' | cut -d/ -f1 > out.txt
ip addr           # every address of every interface
ip -br addr       # one line each: lab7 UNKNOWN 10.77.3.14/24
ip addr show lab7
```

- `/24` is the prefix length: how much of the address is the network.

**Remember:** `ip addr`, `ip -br addr`.
