# Answer: Read the expression from stdin

```sh
sh gen-pkgs.sh | nix path-info -f - zlib > out.txt
```

- `-f -` reads the file from stdin, then `zlib` picks the attribute as with
  `-f file attr`. A here-string works too:
  `nix path-info -f - hello <<< 'import <nixpkgs> { }'`.
- `--expr "$(sh gen-pkgs.sh)"` gets the same result, but `--expr` takes no
  attribute: write `--expr '(...).zlib'` or use `-f -`.

**Remember:** `-f -` = the Nix file comes from stdin.
