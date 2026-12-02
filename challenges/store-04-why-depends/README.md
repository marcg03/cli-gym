# Answer: Find why a package is in a closure

```sh
nix why-depends ./result "$(nix path-info -f pkgs.nix openssl)"
nix why-depends -f pkgs.nix app openssl     # the same, by attribute
```

- It prints the chain from the first path to the second: here app, then curl,
  then openssl. `--all` shows every chain, not just one.
- The classic use: `nix why-depends /run/current-system <big path>` to find
  which part of your system pulls in something heavy.

**Remember:** `nix why-depends A B` = why A needs B.
