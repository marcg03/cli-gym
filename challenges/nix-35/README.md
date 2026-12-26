# Answer: See what nixpkgs changes in a library

```sh
nix build --inputs-from ./app nixpkgs#tinyfx.src -o released
nix build --inputs-from ./app --impure -o built --expr '
  with (builtins.getFlake "nixpkgs").legacyPackages.x86_64-linux;
  srcOnly tinyfx'
diff -rq released/ built/ | sed 's|^Files released/\(.*\) and .*|\1|' > changed.txt
```

- `released` is the source before nixpkgs's changes, `built` the one after them. `diff -ru released/ built/` shows the changes themselves.
- Two files come from `patches`, and `src/presets.c` from `postPatch`: reading only the list of patches would miss it.
- Many packages have no changes at all, and then the two folders are the same. In the gym's nixpkgs, raylib 6.2 is like that, while glfw, the library it opens windows with, is patched.

**Remember:** `diff -ru` between `pkg.src` and `srcOnly pkg` = everything nixpkgs changed.
