# Answer: Move a branch with plumbing

```sh
git update-ref refs/heads/backup HEAD~2
```

- A branch is a file holding a hash. `update-ref` writes it safely and logs it
  in the reflog. `git branch -f backup HEAD~2` is the porcelain version.

**Remember:** `git update-ref refs/heads/name rev`.
