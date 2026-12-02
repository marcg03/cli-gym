# Answer: List a closure

```sh
nix-store -qR ./result > out.txt
```

- `-qR` (`--query --requisites`) is the closure: the path and everything it
  refers to, recursively. `nix path-info -r ./result` prints the same.
- `nix-store -q --tree ./result` shows it as a tree.

**Remember:** `nix-store -qR` = everything a path needs.
