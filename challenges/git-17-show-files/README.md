# Answer: List the files a commit changed

```sh
git show --name-only --format= $(git log -1 --format=%h -- config.ini) > out.txt
git show --name-only --format= <commit>
```

- `git show` prints a commit and its diff. `--name-only` lists only the file
  names, `--stat` adds counts, `--format=` drops the header.

**Remember:** `git show --stat <commit>`.
