# Answer: Read a process's capabilities

```sh
grep Cap /proc/<PID>/status      # CapEff: 0000000000000400
capsh --decode=0000000000000400  # cap_net_bind_service
getpcaps <PID>
```

- Capabilities are root's powers split in about 40 pieces. A process can hold
  some without being root. `CapEff` is what it can use now.

**Remember:** `grep Cap /proc/PID/status`, `capsh --decode=`.
