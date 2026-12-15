# Answer: Show process memory in MiB

```sh
top -b -n 1 -e m > out.txt
```

- `-e k|m|g|t|p|e` scales the process columns; the default is KiB with no
  suffix, so `65536` under RES means 64 MiB. Scaled values get a letter:
  `64.0m`. In interactive top, `e` cycles.
- These are the kernel's numbers from `/proc/PID/statm` (in pages), turned
  into KiB by top; `ps -o rss,vsz` shows the same RES and VIRT in KiB.

**Remember:** `-e m`; plain numbers are KiB.
