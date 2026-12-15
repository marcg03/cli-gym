# Answer: Collapse repeats that differ in the first field

```sh
uniq -f 1 status.log > out.txt
```

- `-f N` skips the first N blank-separated fields, `-s N` skips N more
  characters, `-w N` compares only N characters. The first line of each run
  is the one printed.

**Remember:** `uniq -f N`: skip N fields when comparing.
