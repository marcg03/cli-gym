# Answer: Find lines only in one list

```sh
comm -23 <(sort a.txt) <(sort b.txt) > out.txt
```

- `-23` hides the second and the shared column: what only the first file has.

**Remember:** `comm -23`: only in the first.
