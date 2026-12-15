# Answer: Cut a column aligned with spaces

```sh
tr -s ' ' < table.txt | cut -d' ' -f2 > out.txt
```

- cut's delimiter is exactly one character: each space starts a new (empty)
  field. `tr -s ' '` squeezes runs into one; `awk '{print $2}'` splits on runs
  of blanks by itself. Leading spaces would still make field 1 empty for cut.

**Remember:** Squeeze the spaces first (`tr -s ' '`), or use awk.
