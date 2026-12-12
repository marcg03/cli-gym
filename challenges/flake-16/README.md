# Answer: Run one command in a dev shell

```sh
nix develop ./site -c sh -c 'echo "$DATABASE_URL"' > out.txt
```

- `nix develop` enters `devShells.<system>.default` (or `#name`); `-c CMD
  ARGS` (`--command`) runs one command there and exits. The shellHook
  runs before it.
- The `$` must be expanded inside the shell, hence `sh -c '...'`.

**Remember:** `nix develop -c cmd`.
