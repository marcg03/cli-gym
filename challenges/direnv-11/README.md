# Answer: Give a project its own virtualenv

```sh
echo 'layout python3' > proj/.envrc
direnv allow proj
```

- `layout python3` makes `.direnv/python-3.x/` on first load and activates
  it (`VIRTUAL_ENV`, `PATH`). Others: `layout node` (adds
  `node_modules/.bin` to PATH), `layout go`, `layout uv`, `layout pipenv`.
- `.direnv/` is direnv's per-project cache: put it in `.gitignore`.

**Remember:** `layout python3`.
