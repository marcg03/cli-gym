# Answer: Leave big files out of a sync

```sh
rsync -a --max-size=100k media/ thumbs/
```

- Size suffixes: `k`, `m`, `g` (1024-based; `kb`, `mb` for 1000).
  `--min-size` skips files smaller than the limit.

**Remember:** `--max-size=SIZE` (and `--min-size`).
