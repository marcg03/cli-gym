# Answer: Apply a patch made in another folder

```sh
patch -p1 < fix.patch
```

- `-p1` drops the first part (`a/` or `b/`) from each path in the patch.
  `--dry-run` tries without changing anything; `git apply` reads the same
  format.

**Remember:** `patch -pN`: strip N leading path parts.
