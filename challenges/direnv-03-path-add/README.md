# Answer: Put a project's scripts on PATH

```sh
echo 'PATH_add scripts' > proj/.envrc
direnv allow proj
```

- `PATH_add dir` prepends the folder, as an absolute path, relative to the
  `.envrc`. direnv's standard library has more: `dotenv`, `source_env`,
  `use nix`, `use flake` (faster and cached with nix-direnv), `watch_file`.

**Remember:** `PATH_add scripts`.
