# Answer: Use another identity for some folders

```ini
[includeIf "gitdir:~/work/"]
    path = ~/work.gitconfig
```

- `includeIf` loads another file only when the repository is under that folder
  (keep the trailing `/`): a work email for work repositories.

**Remember:** `[includeIf "gitdir:~/work/"]`.
