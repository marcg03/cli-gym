# Answer: Read CSV with quoted commas

```sh
awk --csv '{print $2}' books.csv > out.txt
```

- `--csv` (`-k`) splits like RFC 4180: commas inside quotes stay, quotes are
  removed and `""` becomes `"`. Plain `-F,` splits inside quotes too.
- Before 5.3: `FPAT` describes what a field looks like, but keeps the
  quotes.

**Remember:** `gawk --csv` (gawk 5.3+).
