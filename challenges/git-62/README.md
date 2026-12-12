# Answer: Add another repository as a submodule

```sh
git submodule add /tmp/textlib.git vendor/textlib
git commit -m 'Add textlib'
```

- A submodule records another repository's URL in `.gitmodules` and pins one
  of its commits. Its files are not part of your history.
- Local paths as submodule URLs are blocked by default since git 2.38; this
  machine allows them with `protocol.file.allow=always`.

**Remember:** `git submodule add URL path`.
