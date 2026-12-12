# Answer: Show the lines after a match

```sh
grep -A 2 ERROR server.log > out.txt
```

- `-A N` (after) prints N lines after each match: what happened next.
- Groups that are not next to each other are separated by a `--` line.

**Remember:** `grep -A N` adds context after a match.
