# Answer: Delete everywhere except in one folder

```sh
find work -path work/keep -prune -o -name '*.tmp' -exec rm {} +
```

- The obvious ending, `-delete`, is refused: it turns on `-depth` (contents
  before their folder), and by then it is too late for `-prune` to skip
  anything. So find stops with an error and deletes nothing.
- Forcing it with an explicit `-depth` would delete the files in `keep` too.
- Without `-prune`, `-delete` works: `find work -name '*.tmp' ! -path
  'work/keep/*' -delete`. It still walks through `keep`, but spares it.

**Remember:** `-prune` and `-delete` don't mix: use `-exec rm {} +`.
