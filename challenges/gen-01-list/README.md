# Answer: List a profile's generations

```sh
nix-env -p system --list-generations | awk '{print $1}' > out.txt
```

- Each generation is a symlink `system-N-link` next to the profile, and
  `system` points to the current one. `ls -l system*` shows the same.
- On NixOS: `nixos-rebuild list-generations`, or
  `nix-env -p /nix/var/nix/profiles/system --list-generations`.

**Remember:** `nix-env -p <profile> --list-generations`.
