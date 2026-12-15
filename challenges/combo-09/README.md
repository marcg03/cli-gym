# Answer: Upload only the files that changed

```sh
cd site
git diff --name-only --diff-filter=AM deployed | rsync -a --files-from=- . ../upload/
```

- `--name-only` prints one path per line; `--diff-filter=AM` keeps added and modified files. A deleted file would still be listed without it, and rsync would fail on it ("link_stat ... failed", exit 23) after copying the rest.
- `--files-from=-` reads the list from stdin, relative to the source folder `.`, and implies `-R`: `css/site.css` lands in `upload/css/site.css`, folders created as needed.
- One name per line, so spaces are fine; for names with newlines use `git diff -z` with `rsync --from0`.
- `git diff --name-only deployed` compares with the working tree; `deployed HEAD` with the last commit.

**Remember:** `git diff --name-only --diff-filter=AM REF | rsync -a --files-from=- . DEST/`: git names the changed files, rsync copies just those with their folders.
