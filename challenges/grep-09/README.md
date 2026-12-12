# Answer: Remove empty lines

```sh
grep -v '^$' list.txt > out.txt
```

- `^$` is a line where the start is right next to the end: an empty line.
- `-v` keeps every line that is not empty.

**Remember:** `grep -v '^$'` drops empty lines.
