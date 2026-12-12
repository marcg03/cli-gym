# Answer: Reserve huge pages

```sh
sysctl -w vm.nr_hugepages=16
grep -i huge /proc/meminfo
```

- Huge pages map 2 MiB (or 1 GiB) at once instead of 4 KiB: fewer TLB misses for
  databases and VMs that ask for them (PostgreSQL `huge_pages`, QEMU `-mem-path`).
- Reserved pages are taken from normal memory at once. Reserve them early or at
  boot (`hugepages=16`): later, memory may be too fragmented.
- Transparent huge pages (`/sys/kernel/mm/transparent_hugepage/enabled`) are the
  automatic kind, and sometimes blamed for latency spikes.

**Remember:** `vm.nr_hugepages`, `/proc/meminfo`.
