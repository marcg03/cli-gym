# Answer: Find the slice using the most memory

```sh
cd /sys/fs/cgroup
grep . {front,batch,data}.slice/memory.current
echo batch.slice > ~/out.txt
```

- Kernel: `memory.current` of a group includes everything below it, so the slice's file
  is already the total. The biggest single service, `web`, is in another slice.
- `systemd-cgtop -m` shows the same live, sorted by memory.
- It also counts files the services have in the page cache, so it's more than the
  sum of their RSS.

**Remember:** `memory.current` on a slice, or `systemd-cgtop -m`.
