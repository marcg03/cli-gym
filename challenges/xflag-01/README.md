# Answer: Keep only the lines that appear once

```sh
sort words.txt | uniq -u > out.txt
```

- `uniq -u` prints only the lines that are *not* repeated. `sort -u` and plain
  `uniq` print every distinct line once, duplicates included once. `uniq -d`
  prints one copy of each repeated line. uniq only sees adjacent lines, so sort
  first.
- `-u` elsewhere: `sort -u` unique, `cp -u` / `mv -u` only when newer, `ps -u`
  by user, `date -u` UTC, `set -u` unset variables are errors.

**Remember:** `uniq -u` = lines seen once; `sort -u` = each line once.
