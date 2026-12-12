# Answer: Drop an input you don't need

```nix
inputs = {
  tool.url = "path:./tool";
  tool.inputs.testdata.follows = "";
};
```

- `follows = ""` points the input at nothing, so it is never fetched. Fine as
  long as the flake doesn't use it for what you evaluate: impermanence's
  `nixpkgs` and `home-manager` inputs are only for its tests, so configs drop them.
- `nix flake metadata` lists every input that would be fetched.

**Remember:** `inputs.x.inputs.y.follows = "";`
