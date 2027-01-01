# Answer: Slow a command down before it gets killed

```sh
systemd-run --scope -p MemoryHigh=200M -p MemoryMax=300M ./build.sh
```

- Kernel: above `MemoryHigh=` it takes memory back (drops cached files, swaps) and makes the
  processes wait. Above `MemoryMax=`, if it can't free enough, it kills.
- With `MemoryHigh=` alone nothing is killed, but a command that really needs more can
  crawl forever.

**Remember:** `MemoryHigh=` slows, `MemoryMax=` kills.
