# Answer: Edit a file in place with awk

```sh
awk -i inplace '{$3 += 10} 1' prices.txt
```

- `-i inplace` loads gawk's inplace extension: each file's output replaces
  the file. `-v inplace::suffix=.bak` keeps a backup.
- Other awks: write to a temporary file and `mv` it back.

**Remember:** `gawk -i inplace`.
