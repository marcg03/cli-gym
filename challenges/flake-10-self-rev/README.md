# Answer: Stamp a build with its git revision

```nix
version = self.shortRev or "dirty";
```

- `self` is the flake's own source, with `outPath`, `lastModified` and,
  when clean, `rev` and `shortRev`. A dirty tree has `dirtyRev` and
  `dirtyShortRev` instead.
- NixOS: `system.configurationRevision = self.rev or "dirty";` puts the
  commit in `nixos-version --configuration-revision`.

**Remember:** `self.rev or "dirty"`.
