# Answer: Match at the end of a line

```sh
grep 'ok$' jobs.log > out.txt
```

- `$` means "end of the line", so `ok$` only matches `ok` as the last characters.

**Remember:** `$` anchors a pattern to the end of the line.
