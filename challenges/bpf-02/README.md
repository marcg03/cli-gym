# Answer: List the BPF programs in the kernel

```sh
bpftool prog show | awk -F: '/tracepoint/ && /sched_process_e/ { print $1 }' | head -1 > out.txt
bpftool map show        # the maps programs keep their data in
bpftool prog dump xlated id 51   # the program's instructions
```

- Everything eBPF lives in the kernel with an ID: programs (tracing, networking
  with XDP and tc, cgroup filters, LSM) and maps. systemd loads some too.
- `bpftool net` shows those attached to interfaces, `bpftool cgroup tree` those on
  cgroups.

**Remember:** `bpftool prog show`, `bpftool map show`.
