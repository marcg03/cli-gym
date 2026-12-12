# Answer: Get a package's store path

```sh
nix eval --raw -f pkgs.nix zlib.outPath > out.txt
```

- `-f file attr` evaluates `attr` in `file` (calling the file if it is a
  function). It works with every command that takes an installable:
  `nix build -f pkgs.nix zlib`, `nix path-info -f pkgs.nix zlib`...
- `nix eval` only computes the path: it never builds and works whether the
  package is in the store or not. `--raw` drops the quotes.
- `nix path-info -f pkgs.nix zlib` prints the same path only if it is already
  in the store; otherwise it fails with "is not valid" (after a "will be built"
  notice: it never builds).
- Globbing `/nix/store/*zlib*` finds every zlib in the store, not the one this
  file means.

**Remember:** `nix eval --raw -f file attr.outPath` = a package's store path.
