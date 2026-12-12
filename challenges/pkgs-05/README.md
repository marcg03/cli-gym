# Answer: Call a package function

```nix
let pkgs = import <nixpkgs> { }; in pkgs.callPackage ./tool.nix { }
```

- `callPackage` reads the function's argument names (`lib.functionArgs`) and
  passes the attributes of the same name from pkgs, plus any you give in the
  second argument. It also adds `.override` to the result.
- `import ./tool.nix pkgs` fails: the function has no `...`, so the other
  100,000 attributes of pkgs are unexpected arguments.

**Remember:** `pkgs.callPackage ./file.nix { }`.
