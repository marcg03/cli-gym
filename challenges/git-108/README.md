# Answer: See which files each commit added, changed or deleted

```sh
git log --name-status --format=%s > out.txt
```

- `--name-only`: paths only. `--stat`: paths with a +/- bar and line counts.
  `--shortstat`: one summary line. `-p`: the full patch.
- Status letters: A added, M modified, D deleted, R renamed (with a
  similarity score), C copied, T type changed.

**Remember:** `git log --name-status` lists each commit's files with A/M/D/R status letters.
