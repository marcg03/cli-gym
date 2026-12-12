# Answer: Cut out a field

```sh
cut -d , -f 3 people.csv > out.txt
```

- `-d ,` sets the delimiter (a tab unless you set it), and `-f 3` picks field 3.
- cut splits at every single delimiter. Two spaces in a row are an empty field
  between them, which is why awk is better for columns lined up with spaces.

**Remember:** `cut -d , -f 3` picks a CSV column.
