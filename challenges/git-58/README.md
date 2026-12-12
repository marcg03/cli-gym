# Answer: Clone only the latest commit

```sh
git clone --depth 1 file:///tmp/server.git shop
```

- `--depth N` keeps only the last N commits: fast for CI and big repositories.
- For a plain path, git copies the repository directly and ignores `--depth`
  with a warning. `file://` makes it go through the normal transport.

**Remember:** `--depth 1`; local paths need `file://`.
