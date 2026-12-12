# Answer: Empty a file without deleting it

```sh
truncate -s 0 app.log      # or: > app.log
```

- A program that has the log open keeps writing to the same file. Deleting it
  frees no space while it's open; emptying it does.
- `truncate -s SIZE` sets any size.

**Remember:** `truncate -s 0 file` or `> file`.
