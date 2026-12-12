# Answer: Load a named dev shell

```sh
echo 'use flake .#docs' > site/.envrc
direnv allow site
```

- `use flake` takes any flake ref: `.#name`, `../other#name`,
  `github:owner/repo#name`. Each ref gets its own cache in `.direnv`
  (`flake-profile-<hash>`).

**Remember:** `use flake .#name`.
