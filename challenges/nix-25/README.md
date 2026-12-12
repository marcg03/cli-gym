# Answer: Read the Nix file from stdin

```sh
sh gen-pkgs.sh | nix eval --raw -f - zlib.outPath > out.txt
```

- `-f -` reads the file from stdin, then `zlib.outPath` picks the attribute as
  with `-f file attr`. A here-string works too:
  `nix eval --raw -f - hello.outPath <<< 'import <nixpkgs> { }'`.
- `--expr "$(sh gen-pkgs.sh)"` gets the same result, but `--expr` takes no
  attribute: write `--expr '(...).zlib.outPath'` or use `-f -`.
- `-f -` works with every command that takes an installable: `nix build -f -
  zlib`, `nix path-info -f - zlib` (which needs zlib in the store already).

**Remember:** `-f -` = the Nix file comes from stdin.
