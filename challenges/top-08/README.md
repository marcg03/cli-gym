# Answer: Show the system memory totals in GiB

```sh
top -b -n 1 -E g > out.txt
```

- `-E k|m|g|t|p|e` scales the summary lines (`GiB Mem :`, `GiB Swap:`);
  procps 4 defaults to MiB. In interactive top, `E` cycles through them.
- `-e` does the same for the process columns (VIRT, RES, SHR).
- All are powers of 1024 (KiB, MiB, GiB), whatever the letter.

**Remember:** `-E g` summary, `-e m` processes.
