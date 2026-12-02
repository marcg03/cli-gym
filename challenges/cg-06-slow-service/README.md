# Answer: Find why a service is slow

```sh
systemctl show -p CPUQuotaPerSecUSec worker   # 30ms
cat /sys/fs/cgroup/system.slice/worker.service/cpu.stat   # nr_throttled grows
systemctl set-property --runtime worker CPUQuota=         # empty: no limit
```

- A process that is slow while the machine is idle is often throttled by its
  cgroup. `cpu.stat` counts it: `nr_throttled`, `throttled_usec`.
- Containers hit this too (`docker run --cpus`, Kubernetes CPU limits).

**Remember:** slow with idle CPU: look at `cpu.max` and `cpu.stat`.
