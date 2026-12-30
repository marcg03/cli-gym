# Answer: Fix a slow container on an idle machine

```sh
podman inspect -f '{{.HostConfig.NanoCpus}}' api         # 50000000: 0.05 CPU
podman exec api cat /sys/fs/cgroup/cpu.stat              # nr_throttled grows
podman update --cpus 1 api
```

- Kernel: `cpu.max` gives a group so much CPU time per period, here 5 ms in every
  100 ms. Once it's used up, all its processes wait for the next period, even with
  an idle CPU. `cpu.stat` counts that as throttling.
- `podman update` changes the limit on the running container.

**Remember:** slow with idle CPU: `cpu.max` and `nr_throttled`.
