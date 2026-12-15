# Answer: Find the commit that deleted a file

```sh
git log --diff-filter=D --format=%s -- legacy.py > out.txt
```

- `git log -- legacy.py` also lists the commits that added and changed it.
- Filter letters: A added, C copied, D deleted, M modified, R renamed; lower
  case excludes (`--diff-filter=d`). To get the file back:
  `git restore --source=COMMIT~1 legacy.py`.

**Remember:** `git log --diff-filter=D -- PATH` keeps only commits that deleted PATH.
