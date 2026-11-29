# Answer: Find big files

```sh
find project -type f -size +1k > out.txt
```

- `-size +1k` means more than 1 KiB, `-size -1k` less, `-size 1k` exactly. The
  units are `c` (bytes), `k`, `M` and `G`.
- find rounds sizes up to whole units, so `-size -1k` only matches empty files. For
  small limits, count in bytes: `-size -500c`.
- `-type f` matters here: folders have a size too, often 4 KiB.
- A classic: `find / -type f -size +100M` finds what fills a disk.

**Remember:** `-size +1k` finds files bigger than 1 KiB.
