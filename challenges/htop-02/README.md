# Answer: Open htop sorted by memory

```sh
htop -s PERCENT_MEM
```

- `-s COLUMN` / `--sort-key=COLUMN` takes the column's internal name:
  `PERCENT_MEM`, `PERCENT_CPU`, `M_RESIDENT` (RES), `TIME`, `PID`.
  `htop --sort-key=help` lists them all.
- Inside htop: `M` memory, `P` CPU, `T` time, `N` PID, or F6 for a menu.
- Like `-t`, it is saved to htoprc when htop quits.

**Remember:** `htop -s PERCENT_MEM`; `--sort-key=help`.
