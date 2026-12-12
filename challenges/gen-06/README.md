# Answer: Old versions that GC won't free

```sh
nix profile wipe-history --profile ./system
nix store gc
```

- Every generation is a GC root, so everything any old generation uses stays.
  Delete the generations first, then collect.
- Legacy: `nix-env -p system --delete-generations old`, then
  `nix-collect-garbage`.
- On NixOS, `sudo nix-collect-garbage -d` (or `--delete-older-than 14d`) does
  both for all profiles in /nix/var/nix/profiles; this profile lives elsewhere.
  It stays the usual command because `nix store gc` deletes no generations.

**Remember:** GC frees little? Old generations are roots.
