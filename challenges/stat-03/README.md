# Answer: Get a file's modification time in seconds

```sh
stat -c %Y report.pdf > out.txt
```

- `%X` `%Y` `%Z` `%W`: access, modification, change, birth time in epoch
  seconds; lower-case `%x` `%y` `%z` `%w` as dates. `date -r FILE +%s` gives
  the same.

**Remember:** `stat -c %Y` (epoch); `%y` human.
