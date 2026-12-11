# Answer: Turn human sizes into bytes

```sh
numfmt --from=iec < limits.txt > out.txt
```

- `--from=iec` reads `K M G` as powers of 1024, `--from=si` as powers of 1000,
  and `--from=auto` reads `Ki` as 1024 and `K` as 1000.
- systemd (`MemoryMax=512M`), `ls`, `du`, `df`, `sort -h` and `find -size` treat
  `K M G` as 1024-based. `dd`, `truncate`, `head -c` and `numfmt --from=auto` say
  `KB MB` for 1000 and `K M` or `KiB MiB` for 1024.

**Remember:** `numfmt --from=iec` reads `2G` as 2×1024³ bytes.
