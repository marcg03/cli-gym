# Answer: Let a script bring its own tools

```sh
#!/usr/bin/env nix
#! nix shell nixpkgs#cowsay --command bash
cowsay "deploy freeze starts friday"
```

- When `nix` runs a file whose next lines start with `#! nix`, it takes
  its arguments from them (as many lines as you like) and appends the
  script's path: here `nix shell nixpkgs#cowsay --command bash banner.sh`.
- Pin it for reproducibility: `github:NixOS/nixpkgs/<rev>#cowsay`. A
  relative flake ref (`./tools#lint`) is relative to the script's folder.

**Remember:** `#!/usr/bin/env nix` then `#! nix shell PKGS --command bash`.
