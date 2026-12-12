# Answer: Print something before the first line

```sh
awk 'BEGIN {print "day amount"} {print}' sales.txt > out.txt
```

- `BEGIN {...}` runs once, before the first line is read: for headers and settings.
- `print` with nothing after it prints the whole line, like `print $0`.

**Remember:** `BEGIN` runs before the input, `END` after it.
