# Answer: The source you read isn't the one you link

```sh
nix build ./app#tinyfx.src --no-link --print-out-paths > out.txt
```

- `--inputs-from ./app` gives the nixpkgs that `app` pins, untouched. The overlay is applied in `app/flake.nix`, after that, so `nixpkgs#tinyfx` never sees it.
- Ask the package set the overlay was applied to. This flake offers it as `legacyPackages`, so `./app#tinyfx` works.
- A NixOS configuration always offers its own: `.#nixosConfigurations.HOST.pkgs.tinyfx.src`.
- With neither, go through the package that uses the library: `nix build --impure --expr 'builtins.map (d: d.src) (builtins.getFlake (toString ./app)).packages.x86_64-linux.default.buildInputs'` builds the sources of all its libraries.
- The source after the patches: `srcOnly` from the same set, `(builtins.getFlake (toString ./app)).legacyPackages.x86_64-linux`.

**Remember:** `nixpkgs#pkg` ignores your overlays: take `pkg.src` from the package set your flake builds with.
