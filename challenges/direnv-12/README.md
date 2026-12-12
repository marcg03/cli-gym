# Answer: Trust a whole folder of projects

```toml
# ~/.config/direnv/direnv.toml
[whitelist]
prefix = [ "~/work" ]
```

- `prefix` trusts every `.envrc` below those folders, edits included;
  `exact` trusts given files or folders only. Use it for your own code,
  never for folders where you clone other people's.
- The file lives in `$XDG_CONFIG_HOME/direnv/` (or `$DIRENV_CONFIG`), next
  to `direnvrc` and `lib/*.sh`, which are bash loaded before every `.envrc`.

**Remember:** `[whitelist] prefix` in `direnv.toml`.
