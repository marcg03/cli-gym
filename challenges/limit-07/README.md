# Answer: Fix a memory limit that floods the swap

```sh
systemd-run --scope -p MemoryMax=200M -p MemorySwapMax=0 ./build.sh
```

- Kernel: `MemoryMax=` only counts RAM. At the limit the kernel first moves the group's memory
  to swap, and kills only when nothing more can be moved.
- `MemorySwapMax=` is the separate limit on swap. At 0, going over means being killed
  right away.

**Remember:** for a real ceiling, `MemoryMax=` and `MemorySwapMax=0`.
