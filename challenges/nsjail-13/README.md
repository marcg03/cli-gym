# Answer: Limit an nsjail's memory with cgroup v2

```sh
nsjail -Mo -Q -c / -E PATH --use_cgroupv2 --cgroup_mem_max 50000000 -- "$@"
```

- nsjail's `--cgroup_*` options default to cgroup v1 paths
  (`/sys/fs/cgroup/memory`). `--use_cgroupv2` (or `--detect_cgroupv2`) uses
  the unified tree at `--cgroupv2_mount`.

**Remember:** nsjail needs `--use_cgroupv2` on modern systems.
