# Answer: Read a process's capabilities

```sh
capsh --decode=$(awk '/^CapEff/ { print $2 }' /proc/$(systemctl show -p MainPID --value worker)/status) | sed 's/.*=//' > out.txt
grep Cap /proc/<PID>/status      # CapEff: 0000000000000400
capsh --decode=0000000000000400  # cap_net_bind_service
getpcaps <PID>
```

- Capabilities are root's powers split in about 40 pieces. A process can hold
  some without being root. `CapEff` is what it can use now.

**Remember:** `grep Cap /proc/PID/status`, `capsh --decode=`.
