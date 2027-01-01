# Answer: Open a shell where everything is limited

```sh
systemd-run --scope -p MemoryMax=200M -p OOMPolicy=continue bash
./build.sh
./test.sh
exit
```

- Every process starts in its parent's cgroup, so all you run in that shell is
  limited too.
- Kernel: over the limit, it kills one process. systemd: sees that, and with the default
  `OOMPolicy=stop` ends the rest of the scope, your shell included. `continue` leaves
  it alone.

**Remember:** a limited shell: `systemd-run --scope -p MemoryMax=... -p OOMPolicy=continue bash`.
