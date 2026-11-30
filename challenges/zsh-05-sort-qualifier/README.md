# Answer: Find the biggest file

```sh
print -l project/**/*(.OL[1]) > out.txt
```

- Qualifiers combine: `.` plain files, `OL` sorted by size, largest first, `[1]`
  the first match.
- `oL` sorts smallest first, `om` newest first: `*(om[1])` is the latest file.

**Remember:** `*(.OL[1])` is the biggest file.
