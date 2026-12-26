# Answer: Get a library's source as it is really built

```sh
nix build --inputs-from ./app --impure -o tinyfx-src --expr '
  with (builtins.getFlake "nixpkgs").legacyPackages.x86_64-linux;
  srcOnly tinyfx'
```

- `srcOnly pkg`, from nixpkgs, is the same package stopped after its patch phase: it unpacks `src`, applies `patches`, runs `postPatch`, and keeps the resulting folder.
- `pkg.src` is the other version, before any of that. Applying `pkg.patches` by hand isn't enough: here `postPatch` changes `src/presets.c` too.
- `srcOnly` is a function, not a package, so it needs `--expr`. `--inputs-from` also decides what `getFlake "nixpkgs"` means; `--impure` allows a flake name without a fixed revision.
- To write `${builtins.currentSystem}` instead of `x86_64-linux`, put `--impure` before `--inputs-from`: in the other order Nix 2.35 says the attribute is missing.
- Changes made in later phases (`preConfigure`, `preBuild`) are not in it.
- `-o` makes a link that also keeps the source from garbage collection.

**Remember:** `pkg.src` = before nixpkgs's patches, `srcOnly pkg` = after them, what the compiler sees.
