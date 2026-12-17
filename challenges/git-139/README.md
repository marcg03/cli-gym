# Answer: Roll back the code but not the tests

```sh
git restore --source=v1 -- '*.py' ':!tests'
```

- A tree-ish (`v1`, `v1:shop`) is always a whole tree; which files of it to use is the pathspec after `--`.
- In a pathspec `*` matches `/` too, so `'*.py'` finds `shop/api/routes.py`. Unquoted, the shell expands `*.py` first, to `main.py` only. `:(glob)` makes `*` stop at `/` (`**/` for any depth).
- `:!PATH` or `:(exclude)PATH` removes matches; `:^` is the same and safer in bash history expansion (quote it anyway). Other magic: `:(icase)`, `:(top)` / `:/` (from the repository root, wherever you are), `:(literal)`.
- Pathspecs are relative to the current folder; `REV:dir` is relative to the root unless written `REV:./dir`.

**Remember:** Pick files with a quoted pathspec: in git `'*.py'` matches in every folder, and `':!tests'` (`:(exclude)tests`) drops a path.
