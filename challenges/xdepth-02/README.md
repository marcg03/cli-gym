# Answer: Clone only the latest commit of a local repository

```sh
git clone --depth 1 "file://$PWD/repo" shallow
```

- For a plain local path, git ignores `--depth` ("--depth is ignored in local
  clones; use file:// instead") and copies everything. A `file://` URL makes
  it fetch like a remote, so the depth applies.
- `git rev-list --count HEAD` shows the depth; `git fetch --unshallow` gets the
  rest.

**Remember:** `--depth` is ignored for a local path: clone from `file://`.
