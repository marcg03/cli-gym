# Answer: List which files match

```sh
grep -rl TODO project > out.txt
```

- `-l` (files with matches) prints each matching file's name once, not the lines.
- `-L` prints the files that do not match.
- Short options combine: `-rl` is `-r -l`.

**Remember:** `grep -l` lists the files that match.
