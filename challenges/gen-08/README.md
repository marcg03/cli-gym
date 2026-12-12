# Answer: See what changed between generations

```sh
nix store diff-closures ./system-2-link ./system-3-link > out.txt
```

- One line per package whose version or size changed, with the size
  difference: here curl 8.4 to 8.5 and htop added.
- After an update on NixOS: `nix store diff-closures /run/booted-system
  /run/current-system`, or two `/nix/var/nix/profiles/system-N-link`.

**Remember:** `nix store diff-closures OLD NEW` = what an update changed.
