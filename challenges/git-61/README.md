# Answer: Check out only one folder

```sh
git sparse-checkout set docs
```

- Cone mode (the default) takes folder names: `set docs src/lib`. Top-level
  files always stay. `add` adds folders, `disable` brings everything back.
- Pair it with a partial clone so the other folders are never downloaded.

**Remember:** `git sparse-checkout set folder...`.
