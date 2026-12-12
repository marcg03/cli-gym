# Answer: Search commit messages

```sh
git log --grep=database --format=%s > out.txt
```

- `--grep=` searches the messages; `-i` ignores case.

**Remember:** `git log --grep=word`.
