# Answer: Old versions that GC won't free

```sh
nix-env -p system --delete-generations old
nix-collect-garbage
```

- Every generation is a GC root, so everything any old generation uses stays.
  Delete the generations first, then collect.
- On NixOS, `sudo nix-collect-garbage -d` (or `--delete-older-than 14d`) does
  both for all profiles in /nix/var/nix/profiles; this profile lives elsewhere.

**Remember:** GC frees little? Old generations are roots.
