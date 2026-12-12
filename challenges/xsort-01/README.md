# Answer: List git tags in version order

```sh
git -C repo tag --sort=version:refname       # or v:refname
```

- Tags sort as text by default, so `v1.10.0` lands before `v1.2.0`.
  `--sort=version:refname` (`v:refname`) compares numbers inside;
  `-version:refname` reverses.
- The same idea is `sort -V`, `ls -v` and `ls --sort=version`. git branch and
  for-each-ref take `--sort=-committerdate`; ps takes `--sort=-%mem`; lvs takes
  `-O`; lsblk `--sort NAME`.

**Remember:** `git tag --sort=version:refname` = `sort -V`.
