# Answer: Count matching lines

```sh
grep -c GET access.log > out.txt
```

- `-c` (count) prints the number of matching lines instead of the lines.
- It counts lines, not matches: a line with `GET` twice counts once.

**Remember:** `grep -c` counts matching lines.
