# Answer: List a closure

```sh
nix path-info -r ./result > out.txt
```

- `-r` (`--recursive`) is the closure: the path and everything it refers to,
  recursively. Add `-S` for closure sizes.
- Legacy: `nix-store -qR ./result` (`--query --requisites`) prints the same, in
  dependency order; `nix-store -q --tree ./result` shows it as a tree.

**Remember:** `nix path-info -r` = everything a path needs.
