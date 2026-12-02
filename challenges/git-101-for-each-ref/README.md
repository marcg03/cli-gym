# Answer: List refs in your own format

```sh
git for-each-ref --format='%(refname:short): %(subject)' refs/heads > out.txt
```

- It loops over refs with a format: `%(objectname:short)`, `%(committerdate)`,
  `%(upstream)`. `--sort=-committerdate` lists recent branches first.

**Remember:** `git for-each-ref --format=...`.
