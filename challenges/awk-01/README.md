# Answer: Print the first field

```sh
awk '{print $1}' staff.txt > out.txt
```

- awk splits every line into fields at spaces and tabs. `$1` is the first field.
- The program in `{...}` runs once for each line.

**Remember:** `awk '{print $1}'` prints the first column.
