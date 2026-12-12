# Answer: Print any field

```sh
awk '{print $3}' disk.txt > out.txt
```

- `$N` is field N. Any run of spaces or tabs counts as one separator, so columns
  lined up with extra spaces still split cleanly.
- `$0` is the whole line.

**Remember:** `$3` is the third column, however much space is between them.
