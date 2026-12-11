# Answer: Make a MiB file and a MB file

```sh
truncate -s 1M mib.img
truncate -s 1MB mb.img
```

- In GNU coreutils size arguments (`truncate -s`, `dd bs=`, `head -c`, `split
  -b`), `K M G` and `KiB MiB GiB` are powers of 1024; `KB MB GB` are powers of
  1000. So `1M` is 1048576 bytes and `1MB` is 1000000.
- Disk vendors use MB and GB (1000); `lsblk` and `ls -h` print 1024-based
  sizes with a bare `M`.

**Remember:** coreutils sizes: `1M` = `1MiB` = 1048576, `1MB` = 1000000.
