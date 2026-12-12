# Answer: Tag a release

```sh
git tag -a v1.0 -m 'First release'
```

- A plain `git tag v1.0` is just a name. `-a` makes an annotated tag with author,
  date and message, which `git describe` uses. Push tags with `git push --tags`.

**Remember:** `git tag -a name -m msg`.
