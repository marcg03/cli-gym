# Answer: Fix a service that can't start its workers

```sh
systemctl show -p TasksMax pool      # 5
systemctl set-property --runtime pool TasksMax=50
systemctl restart pool
```

- The error is `EAGAIN` from the kernel's `fork`: a limit on processes was reached, not
  a lack of memory. For a service, look at its cgroup first: `pids.max`, set
  by systemd from `TasksMax=`.
- Every service has one, by default 15% of the system's limit.
- The other suspect is the per-user limit, `ulimit -u` or `LimitNPROC=`.

**Remember:** `fork: Resource temporarily unavailable`: `TasksMax=`.
