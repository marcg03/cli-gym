# Answer: Get a package's store path

```sh
nix path-info -f pkgs.nix zlib > out.txt
```

- `-f file attr` evaluates `attr` in `file` (calling the file if it is a
  function) and gives the result to the command. It works with any command
  that takes an installable: `nix build -f pkgs.nix zlib`, `nix eval`...
- `nix path-info` never builds or downloads: a path not in the store fails
  with "is not valid". `nix eval --raw -f pkgs.nix zlib.outPath` prints the
  path whether it is built or not.
- Globbing `/nix/store/*zlib*` finds every zlib in the store, not the one this
  file means.

**Remember:** `nix path-info -f file attr` = the store path of a package.
