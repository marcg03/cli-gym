# Answer: Sort a CSV by a column

```sh
sort -t , -k 2,2 -n people.csv > out.txt
```

- `-t ,` sets the field separator for `-k`, like `cut -d` or `awk -F`.
- `-k 2,2` limits the key to field 2 alone.

**Remember:** `sort -t , -k 2,2 -n` sorts a CSV by a column.
