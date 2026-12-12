# Answer: Make your own package set

```nix
let pkgs = import <nixpkgs> { };
in pkgs.lib.makeScope pkgs.newScope (self: {
  lib2 = self.callPackage ./lib2.nix { };
  app = self.callPackage ./app.nix { };
})
```

- `newScope extra` is a callPackage that looks in `extra` first, then pkgs.
  `makeScope` ties the knot: `self` is the finished set, and it gets
  `callPackage`, `overrideScope` and `packages`.
- This is how `python3Packages`, `gnome` and `xorg` are built.

**Remember:** `lib.makeScope pkgs.newScope (self: { ... })`.
