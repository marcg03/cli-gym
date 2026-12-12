# Answer: Format the output

```sh
awk '{printf "%-10s%.2f\n", $1, $2}' prices.txt > out.txt
```

- `printf` prints with a format, like in C. It adds no newline: write `\n`.
- `%s` is a string, `%-10s` a string padded with spaces to 10 characters, left-aligned.
- `%d` is a whole number, `%.2f` a number with 2 decimals.

**Remember:** `printf "%-10s%.2f\n"` lines up columns.
