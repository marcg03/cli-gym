# Answer: Filter with a list of words from a file

```sh
grep -F -f blocked.txt emails.txt > out.txt
```

- `-f FILE` reads one pattern per line; a line matches if any pattern does.
  Combine with `-F` (fixed strings: `.` is a dot) and `-x` or `-w` as needed.
- `-v -f` keeps the lines matching none of them. An empty pattern file
  matches nothing; an empty line in it matches everything.

**Remember:** `grep -f FILE`: patterns from a file, one per line.
