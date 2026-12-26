# Answer: List the entries of a password store

```sh
find store -name .git -prune -o -type f -printf '%P\n' > out.txt
```

- `-printf` takes the place of `-print` on the right of the `-o`. `%P` is the
  path without the starting point.
- Being an action, it also stops find from adding its own `-print`, so `.git`
  isn't listed.
- To list only the entries, add a test: `-type f -name '*.gpg' -printf ...`.

**Remember:** `-name X -prune -o -type f -printf '%P\n'`.
