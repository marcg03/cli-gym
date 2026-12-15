# Answer: Bring a deployed copy up to date with the repository

```sh
git -C app diff v1 HEAD | patch -p1 -d deploy
```

- git diff writes paths as `a/lib/calc.py` and `b/lib/calc.py`; `-p1` strips that first component, and `-d deploy` runs patch from inside the copy.
- patch only touches the hunks' lines, so `deploy`'s own `workers = 8` and `local.ini` survive; copying `app`'s files over would lose them. A hunk whose context changed there would fail and leave a `.rej` file.
- `git apply --directory=deploy` (run from the parent folder) also works outside a repository, but refuses the whole patch if one hunk doesn't fit; patch applies what it can.
- `git format-patch` / `git am` keep commit messages too, for another repository.

**Remember:** `git diff A B | patch -p1 -d DIR` replays a repository's changes onto any copy of its files, git or not.
