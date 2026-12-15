# Answer: Count the items in a field

```sh
awk '{print $1, split($2, g, ",")}' groups.txt > out.txt
```

- `split()` fills `arr[1]`, `arr[2]`... and returns the count. The separator
  is a regex like FS; without it, FS is used.

**Remember:** `split(s, arr, sep)` returns the number of pieces.
