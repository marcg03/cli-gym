# Answer: Load a .env file

```sh
echo 'dotenv' > proj/.envrc
direnv allow proj
```

- `dotenv [file]` reads `KEY=value` lines (default `.env`) and exports them, the
  format docker compose and many apps use. `dotenv_if_exists` doesn't fail when
  the file is missing.
- Add `watch_file .env` if you want edits to `.env` to reload too.

**Remember:** `dotenv` in `.envrc`.
