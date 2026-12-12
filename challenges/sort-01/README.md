# Answer: Sort lines

```sh
sort fruits.txt > out.txt
```

- `sort` prints the lines of its input in order, alphabetical by default.
- The order depends on the locale. `LC_ALL=C sort` sorts by byte value, with all
  capitals before small letters.

**Remember:** `sort file` sorts lines.
