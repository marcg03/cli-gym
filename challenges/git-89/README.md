# Answer: Find where a setting comes from

```sh
git config --show-origin --get user.email > out.txt
```

- Settings stack: system (`/etc/gitconfig`), global (`~/.gitconfig`), local
  (`.git/config`), worktree; the most specific wins. `--show-origin` and
  `--show-scope` tell you which one.

**Remember:** local beats global beats system.
