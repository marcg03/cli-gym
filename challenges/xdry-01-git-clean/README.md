# Answer: Preview what git clean would delete

```sh
git -C repo clean -nd > out.txt
```

- `-n` (`--dry-run`) prints what would go. git refuses to clean without `-f`
  (`clean.requireForce`), so `-n` and `-f` are the two modes.
- Dry run in other tools: `rsync -n`, `make -n`, `git add -n`, `git push -n`,
  `nix store gc --dry-run`, `nix-collect-garbage --dry-run`, `nixos-rebuild
  dry-build`, `patch --dry-run`, `xargs -t` (print and run) or `-p` (ask).

**Remember:** `git clean -nd` previews; `-fd` deletes.
