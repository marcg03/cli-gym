# Answer: Sort on one field only

```sh
sort -s -k2,2 tasks.txt > out.txt
```

- `-k2` is a key from field 2 *to the end of the line*, so ties on field 2 are
  broken by the note. `-k2,2` stops at field 2.
- Even with `-k2,2`, sort breaks ties by comparing whole lines; `-s` (stable)
  keeps the input order instead.
- Ranges that do stop: `cut -f2`, `awk '{print $2}'`.

**Remember:** `sort -k2` runs to the end of the line; `-k2,2` is one field; `-s` keeps ties in order.
