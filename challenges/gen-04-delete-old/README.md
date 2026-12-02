# Answer: Delete old generations

```sh
nix-env -p system --delete-generations old
```

- Deleting a generation only removes its symlink, so its packages stop being
  GC roots. A garbage collection then frees them.
- On NixOS, `sudo nix-collect-garbage -d` does both, for every profile in
  /nix/var/nix/profiles; you lose the boot entries of the old generations.

**Remember:** `--delete-generations old` = keep only the current one.
