# Answer: Set a variable for one folder

```sh
echo 'export RESTIC_REPOSITORY=/mnt/restic-data-backup/lenovo-loq' > proj/.envrc
direnv allow proj
```

- `.envrc` is bash; direnv keeps what it exports and undoes it when you leave the
  folder. Only exports count: aliases and functions don't survive.
- Your shell needs the hook once: `eval "$(direnv hook zsh)"` (home-manager's
  `programs.direnv.enableZshIntegration` adds it).

**Remember:** `export` in `.envrc`, then `direnv allow`.
