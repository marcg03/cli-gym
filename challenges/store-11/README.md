# Answer: Deduplicate the store

```sh
nix store optimise         # or: nix-store --optimise
```

- It replaces identical files with hard links to one copy (kept in
  /nix/store/.links). Often frees 20 to 40% of a store.
- `nix.settings.auto-optimise-store = true;` does it on every build, and
  `nix.optimise.automatic = true;` on a timer.

In this drill only, the gym keeps the store under /tmp/nix-root, so `roots/*`
look like broken links outside Nix.

**Remember:** `nix store optimise` = hard-link identical files.
