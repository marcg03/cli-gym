# Answer: Find why a package rebuilds

```sh
nix derivation show -f old.nix app > old.json
nix derivation show -f pkgs.nix app > new.json
diff old.json new.json      # look at inputDrvs
echo libpng-1.6 > out.txt
```

- A store path is a hash of the whole recipe, inputs included. The diff shows
  which input `.drv` changed: libpng-1.6, same version, other recipe (as when
  a patch is added). Paths are sorted by hash, so unchanged inputs can show up
  as moved lines: look for the name whose hash differs.
- `nix-diff old.drv new.drv` does the same recursively and readably, and
  `nix why-depends --derivation` explains why it's an input at all.

**Remember:** unexpected rebuild = diff the derivations.
