# Answer: Sort version numbers

```sh
sort -V releases.txt > out.txt
```

- `-V` (`--version-sort`) compares runs of digits as numbers inside text:
  `v1.9` < `v1.10`, `file2` < `file10`. Plain sort compares character by
  character (`1.10` < `1.9`); `-n` stops at the second dot.

**Remember:** `sort -V`: version order.
