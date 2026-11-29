# Answer: Cut out several fields

```sh
cut -d , -f 1,4 people.csv > out.txt
```

- `-f 1,4` picks a list of fields. They come out in file order, joined by the same
  delimiter: `-f 4,1` gives the same result. To reorder, use awk.

**Remember:** `cut -f 1,4` keeps several columns.
