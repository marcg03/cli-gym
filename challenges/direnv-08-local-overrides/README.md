# Answer: Load personal overrides if present

```sh
echo 'source_env_if_exists .envrc.local' >> proj/.envrc
direnv allow proj
```

- `source_env FILE` loads another env file (and watches it);
  `source_env_if_exists` skips a missing one. Put `.envrc.local` in
  `.gitignore`, and load it last so it wins.

**Remember:** `source_env_if_exists .envrc.local`.
