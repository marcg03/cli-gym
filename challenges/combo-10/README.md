# Answer: Find the newest files in a tree

```sh
find srv -type f -printf '%T@ %p\n' | sort -nr | head -n 3 | cut -d' ' -f2- > out.txt
```

- `%T@` is the modification time in seconds since 1970: a plain number, so
  `sort -n` can rank it.
- `cut -d' ' -f2-` drops the time and keeps the rest of the line, spaces
  included.
- `ls -t` sorts one folder only; `ls -tR` sorts within each folder, not across
  them.

**Remember:** `find DIR -type f -printf '%T@ %p\n' | sort -nr | head | cut -d' ' -f2-`.
