# Answer: Match a field exactly

```sh
awk '$2 == "sales"' staff.txt > out.txt
```

- `==` with a quoted string compares the whole field. Unlike `/sales/`, it doesn't
  match `presales`, or `sales` in another column.

**Remember:** `awk '$2 == "x"'` matches one column exactly.
