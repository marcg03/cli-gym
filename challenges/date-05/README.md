# Answer: Convert a list of dates

```sh
date -f dates.txt +%A > out.txt
```

- `-f FILE` reads one date per line and prints each in the format. No loop
  needed.

**Remember:** `date -f file +FORMAT`.
