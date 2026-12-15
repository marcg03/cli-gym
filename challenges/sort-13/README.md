# Answer: Sort by characters inside a field

```sh
sort -k1.3,1.5 tickets.txt > out.txt
```

- A key can start and end inside a field: `-k1.3,1.5` is characters 3 to 5
  of field 1. Without `-t`, fields include their leading blanks unless you
  add `b` (`-k2.1b`).

**Remember:** `-kF.C,F.C`: field F, character C.
