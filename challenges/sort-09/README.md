# Answer: Sort by one column, then another

```sh
sort -k2,2 -k1,1 people.txt > out.txt
```

- `-k2` means from field 2 to the end of the line, so the age (field 3)
  decides ties before `-k1` ever gets a say. `-k2,2` stops the key at field 2.
- `--debug` underlines each key, showing what sort really compares.

**Remember:** `-k2,2`: the key is field 2 only.
