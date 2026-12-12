# Answer: Find a dropped stash

```sh
git fsck --unreachable | grep commit
git log -1 <hash>
echo <hash> > out.txt
```

- A dropped stash or reset commit stays in the object store, unreachable, until
  `gc`. `fsck --lost-found` also writes them to `.git/lost-found/`. Bring it back
  with `git stash apply <hash>` or `git branch name <hash>`.

**Remember:** `git fsck --unreachable`/`--lost-found`.
