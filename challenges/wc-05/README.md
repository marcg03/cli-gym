# Answer: Find the length of the longest line

```sh
wc -L < titles.txt > out.txt
```

- `-L` (`--max-line-length`) gives the widest line in display columns (a tab
  counts up to the next tab stop). `awk '{print length}' | sort -n | tail -1`
  counts characters.

**Remember:** `wc -L`: longest line's display width.
