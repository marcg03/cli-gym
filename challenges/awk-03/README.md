# Answer: Print several fields, in any order

```sh
awk '{print $4, $1}' staff.txt > out.txt
```

- A comma between items in `print` puts a space between them in the output.
- Without the comma (`print $4 $1`), awk glues them together with nothing between.
- Fields can come in any order.

**Remember:** `print $4, $1` prints two columns, swapped.
