# Answer: Count commits

```sh
git rev-list --count main..feature > out.txt
```

- `rev-list` prints commit hashes for a range, `--count` just the number. Also
  `--left-right --count main...feature` for ahead and behind.

**Remember:** `git rev-list --count A..B`.
