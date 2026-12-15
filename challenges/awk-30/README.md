# Answer: Read a column when some fields are empty

```sh
awk -F '\t' '{print $3}' data.tsv > out.txt
```

- The default FS (a single space) splits on runs of blanks and ignores
  leading ones, so empty fields vanish and the columns shift. Any other FS
  splits on each occurrence: two tabs in a row make an empty field.
- `cut -f3` reads tabs too.

**Remember:** `-F '\t'`: exactly one tab per separator.
