# Answer: Pass one argument yourself

```nix
pkgs.callPackage ./tool.nix { jq = pkgs.gojq; }
```

- The second argument of `callPackage` wins over pkgs for the names it sets;
  the rest still come from pkgs.
- Later, `tool.override { jq = pkgs.gojq; }` does the same to an existing
  package.

**Remember:** `callPackage ./f.nix { arg = ...; }` overrides one argument.
