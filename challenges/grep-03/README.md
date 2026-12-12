# Answer: Keep the lines that don't match

```sh
grep -v done tasks.txt > out.txt
```

- `-v` (invert) prints the lines that do not match instead.

**Remember:** `grep -v` removes the matching lines.
