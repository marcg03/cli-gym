# Answer: Load a flake's dev shell on cd

```sh
echo 'use flake' > site/.envrc
direnv allow site
```

- `use flake [ref] [nix args]` loads `devShells.<system>.default` (or
  `.#name`) as `nix develop` would. direnv's own version rebuilds on every
  cd; nix-direnv's caches it in `.direnv/` (`flake-profile-*`, a GC root).
- The first load builds the shell; after that it rebuilds only when
  `flake.nix`, `flake.lock` or a `watch_file` changes.

**Remember:** `use flake`.
