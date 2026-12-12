# Answer: Keep what a dev shell needs to build

```sh
mkdir -p ~/.config/nix
echo 'keep-outputs = true' >> ~/.config/nix/nix.conf
```

- A root on a `.drv` keeps the recipe, not the outputs of its inputs.
  `keep-outputs = true` keeps those too, so build-time tools survive GC.
- That's why nix-direnv's docs ask for, on NixOS:
  `nix.settings = { keep-outputs = true; keep-derivations = true; };`
  otherwise every GC deletes your dev shells' compilers.

**Remember:** dev shells lose their tools at GC = `keep-outputs = true`.
