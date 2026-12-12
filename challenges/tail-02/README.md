# Answer: Start from a given line

```sh
tail -n +2 orders.csv > out.txt
```

- With a plus sign, `tail -n +2` starts at line 2 and prints to the end, so it drops
  a header of any file.

**Remember:** `tail -n +N` prints from line N on.
