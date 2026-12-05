# Answer: Put packages on PATH for a command

```sh
nix shell ./site#fmt ./site#lint -c sh check-all.sh > out.txt
```

- `nix shell A B` starts a shell with those packages' `bin/` on PATH;
  `-c` runs one command instead. Packages come from any flake:
  `nix shell nixpkgs#jq nixpkgs#ripgrep`.
- `nix develop` is different: a package's build environment, not just
  its programs.

**Remember:** `nix shell pkgs... -c cmd`.
