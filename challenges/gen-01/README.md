# Answer: List a profile's generations

```sh
nix-env -p system --list-generations | awk '{print $1}' > out.txt
```

- This stays legacy for scripts: its output is plain text, while
  `nix profile history --profile ./system` (fine to read it yourself) always
  prints color codes, even into a pipe. The check ignores color codes.
- Each generation is a symlink `system-N-link` next to the profile, and
  `system` points to the current one. `ls -l system*` shows the same.
- On NixOS: `nixos-rebuild list-generations`.

**Remember:** `nix-env -p <profile> --list-generations` = plain list for scripts.
