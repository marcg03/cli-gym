# Answer: See where a flake name points

```sh
nix registry list | awk '$2 == "flake:nixpkgs" {print $3}' > out.txt
```

- The registry turns short names such as `nixpkgs` in `nix run nixpkgs#hello`
  into a real flake. There are three: user (~/.config/nix/registry.json),
  system (/etc/nix/registry.json, set by NixOS) and global (downloaded);
  the first match wins.
- `nix flake metadata nixpkgs` shows the exact revision it resolves to.

**Remember:** `nix registry list` = what `nixpkgs#` means.
