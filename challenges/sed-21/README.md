# Answer: Edit only the last line

```sh
sed '$s/,$//' items.txt > out.txt
```

- As an address, `$` is the last line of input (with `-s` or `-i`, of each
  file). In a regex, `$` is the end of the line: here both appear.

**Remember:** `$` = the last line as an address.
