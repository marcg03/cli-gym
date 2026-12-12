# Answer: Compare a field with a number

```sh
awk '$3 > 3000' staff.txt > out.txt
```

- A pattern can be a condition. `$3 > 3000` is true when field 3, read as a number,
  is more than 3000.
- Other comparisons: `<`, `<=`, `>=`, `==` (equal) and `!=` (not equal).

**Remember:** `awk '$3 > 3000'` keeps lines by value.
