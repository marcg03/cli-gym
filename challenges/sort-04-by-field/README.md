# Answer: Sort by one column

```sh
sort -k 2 -n scores.txt > out.txt
```

- `-k 2` (key) sorts on field 2. Fields are separated by spaces, like in awk.
- `-k 2` really means "from field 2 to the end of the line"; `-k 2,2` means field 2
  only. It matters when there are more columns after it.

**Remember:** `sort -k 2 -n` sorts by the second column, as numbers.
