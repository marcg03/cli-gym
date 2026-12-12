# Answer: Keep only the lines that appear once

```sh
uniq -u events.txt > out.txt
```

- `-u` (unique) prints only the lines that are not repeated at all.

**Remember:** `uniq -u` shows what never repeats.
