# Answer: Read the memory the kernel sees

```sh
grep MemTotal /proc/meminfo
free -k        # the same numbers, in a table
```

- `/proc/meminfo` is where `free` and `top` read from. `MemAvailable` is the
  number that matters for "how much can I still use"; `MemFree` ignores the cache
  the kernel can drop.

**Remember:** `/proc/meminfo`: `MemTotal`, `MemAvailable`.
