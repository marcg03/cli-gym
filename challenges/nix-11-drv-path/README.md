# Answer: Find a package's derivation

```sh
nix eval --raw .#packages.x86_64-linux.default.drvPath > out.txt
```

- A derivation is a build recipe. `drvPath` is the `.drv` file in the store,
  `outPath` where the result will be. Both are known before anything is built.

**Remember:** `.drvPath`, `.outPath`.
