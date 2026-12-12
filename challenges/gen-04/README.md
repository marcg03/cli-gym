# Answer: Delete old generations

```sh
nix profile wipe-history --profile ./system
```

- Write `./system`: a bare `--profile system` fails with `cannot read
  directory ""`.
- Deleting a generation only removes its symlink, so its packages stop being
  GC roots. A garbage collection then frees them.
- Legacy: `nix-env -p system --delete-generations old`.
- On NixOS, `sudo nix-collect-garbage -d` does both, for every profile in
  /nix/var/nix/profiles; you lose the boot entries of the old generations.

**Remember:** `nix profile wipe-history` = keep only the current one.
