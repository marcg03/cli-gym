# Answer: Remove spaces and tabs, keep the lines

```sh
tr -d '[:blank:]' < phones.txt > out.txt
```

- `[:blank:]` is only space and tab. `[:space:]` also has the newline, so
  `tr -d '[:space:]'` would glue every number into one line.
- tr writes classes with single brackets: its arguments are sets, not
  regexes.

**Remember:** `[:blank:]` is space and tab; `[:space:]` also has the newline.
