# Answer: Make an input use your nixpkgs

```nix
inputs = {
  lib.url = "path:./lib";
  tool.url = "path:./tool";
  tool.inputs.lib.follows = "lib";
};
```

- `follows` replaces an input of an input with one of yours. The usual line is
  `inputs.<x>.inputs.nixpkgs.follows = "nixpkgs";`: one nixpkgs to download,
  evaluate and build against, instead of one per flake.
- `nix flake metadata` shows the tree of inputs, with "follows" where it applies.

**Remember:** `inputs.x.inputs.nixpkgs.follows = "nixpkgs";`
