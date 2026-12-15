# Answer: List only the folders above a size

```sh
du -h -t 1M data > out.txt
```

- `-t 1M` (`--threshold`) hides smaller entries; `-t -1M` shows only
  smaller ones. Pipe to `sort -h` to rank.

**Remember:** `du -t SIZE`: only entries at least that big.
