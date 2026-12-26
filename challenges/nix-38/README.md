# Answer: The source says 256, the program says 4096

```sh
nix eval --inputs-from ./app --json nixpkgs#tinyfx.patches | tr -d '[]"' | tr , '\n' > patches.txt
grep -l 4096 $(cat patches.txt) | xargs basename > out.txt
```

- The version was right, but `pkg.src` is the source before nixpkgs's changes, and the library is compiled after them. `pkg.patches` lists the patch files.
- `nix edit --inputs-from ./app nixpkgs#tinyfx` shows the whole recipe, `postPatch` included, which can change the source without any patch file.
- To read the code that really runs, build `srcOnly tinyfx` instead of `tinyfx.src`.

**Remember:** same version but different code? nixpkgs patched it: look at `pkg.patches` and `postPatch`.
