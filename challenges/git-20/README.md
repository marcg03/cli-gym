# Answer: Get a commit's full hash

```sh
git rev-parse HEAD~1 > out.txt
```

- `rev-parse` turns any name (`HEAD`, a branch, `HEAD~1`, a short hash) into the
  full hash. `--short` shortens it.

**Remember:** `git rev-parse name`.
