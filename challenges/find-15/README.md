# Answer: Find files changed after another

```sh
find src -type f -newer deploy.stamp > out.txt
```

- `-newer FILE` compares modification times with FILE: the classic "what
  changed since the last deploy/backup" check. `-newermt '2026-01-01'` takes a
  date.

**Remember:** `-newer file`, `-newermt date`.
