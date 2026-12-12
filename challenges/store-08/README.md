# Answer: Garbage that won't go

```sh
nix-store -q --roots "$(nix path-info -f pkgs.nix big-game)"   # games/result
rm games/result
nix store gc
```

- Every `nix build` or `nix-build` leaves a `result` symlink and registers it as
  a GC root (in /nix/var/nix/gcroots/auto). Forgotten result links in old
  folders are the classic reason GC frees less than expected.
- `nix-store -q --roots` stays legacy: the new CLI has no command for it.
- Deleting the link is enough; GC removes the stale root entry itself.

**Remember:** GC frees nothing? Look for forgotten `result` links.
