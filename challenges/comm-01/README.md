# Answer: Find the lines two lists share

```sh
comm -12 <(sort a.txt) <(sort b.txt) > out.txt
```

- `comm` needs sorted input and prints 3 columns: only in the first, only in
  the second, in both. `-1 -2 -3` hide columns: `-12` keeps the shared lines.
- On unsorted files it complains and gives wrong results.

**Remember:** `comm -12` on sorted input.
