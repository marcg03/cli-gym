# Answer: Stage an old version but keep your edits

```sh
git restore --source=v1 --staged app.ini
```

- `-S` (`--staged`) alone leaves the working tree alone; `git status` then shows `MM app.ini`: staged change against HEAD, plus your edits against the staged version.
- `git checkout v1 -- app.ini` would overwrite the file in the working folder as well, losing the edits. So would `git restore -s v1 app.ini` plus `git add`.
- Plumbing equivalent: `git update-index --cacheinfo 100644,$(git rev-parse v1:app.ini),app.ini`.

**Remember:** `git restore -s REV -S FILE` writes REV's version into the index only; the working tree keeps your edits.
