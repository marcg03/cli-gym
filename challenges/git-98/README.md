# Answer: List a commit's files with their hashes

```sh
git ls-tree -r HEAD > out.txt
```

- `ls-tree` lists a tree object; `-r` recurses, `--name-only` keeps paths.

**Remember:** `git ls-tree -r REV`.
