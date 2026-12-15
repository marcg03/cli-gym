# Answer: Join two files on a key

```sh
awk 'NR == FNR {name[$1] = $2; next} {print $1, name[$2]}' customers.txt orders.txt > out.txt
```

- NR counts lines over all files, FNR restarts at each file, so `NR == FNR`
  is true only while reading the first file. `next` skips the rest of the
  script for those lines.
- `join` does this too, but needs both files sorted on the key.

**Remember:** `NR == FNR {...; next}`: load the first file, then process the second.
