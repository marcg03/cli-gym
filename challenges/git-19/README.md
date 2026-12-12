# Answer: Search the tracked files

```sh
git grep -n TODO > out.txt
```

- `git grep` searches only tracked files, fast, and can search any commit:
  `git grep TODO HEAD~3`.

**Remember:** `git grep -n pattern`.
