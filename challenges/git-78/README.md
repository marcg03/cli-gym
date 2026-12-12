# Answer: Pack a repository into one file

```sh
git bundle create shop.bundle --all
```

- A bundle is a repository in a file: copy it to a machine without network,
  then `git clone shop.bundle` or `git fetch shop.bundle`.

**Remember:** `git bundle create file --all`.
