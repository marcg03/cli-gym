# Answer: Take the first bytes of a file

```sh
head -c 16 blob.bin > head.bin
```

- `head -c` and `tail -c` count bytes, `-n` lines. `wc -c` counts bytes too,
  `grep -c` counts lines, and `cut -c` picks characters.

**Remember:** `head -c N` = first N bytes.
