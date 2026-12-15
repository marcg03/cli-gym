# Answer: Find the folders that fill the disk

```sh
du -sh data/*/ | sort -rh | head -n 3 | cut -f2 | sed 's#/$##' > out.txt
```

- `du -s` gives one total per argument; `-h` prints it as `980K`, `1.2M`. `sort -h` (`--human-numeric-sort`) orders those suffixes; `-r` puts the biggest first.
- Plain `sort -r` compares text, so `980K` beats `9.5M`; `sort -n` reads `1.2M` as 1.2 and `980K` as 980.
- Without `-h` on both sides, `du -s data/*/ | sort -rn` (sizes in KiB) works too, and `du -d1 data` lists the subfolders plus the total.
- The trailing `/` in `data/*/` keeps files out of the glob; `--max-depth`/`-d 1` is the alternative.
- du sums the blocks files use (`stat`'s blocks, from the file system), not their byte length; `--apparent-size` counts bytes.

**Remember:** `du -sh DIR/* | sort -rh | head`: `sort -h` understands du's `980K` < `1.2M` < `9.5M`, which plain or `-n` sorting gets wrong.
