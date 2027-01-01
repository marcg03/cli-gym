# Answer: Run a command with a CPU limit

```sh
systemd-run --scope -p CPUQuota=50% ./build.sh
```

- The percentage is of one CPU, not of the machine: `200%` is two full CPUs.
- Kernel: in each period of 100 ms the group runs for 50 ms, then waits. It is slowed
  down, never killed.

**Remember:** `CPUQuota=50%` is half of one CPU, `200%` is two.
