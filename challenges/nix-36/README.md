# Answer: Find the file that defines a package

```sh
EDITOR=echo nix edit --inputs-from ./app nixpkgs#tinyfx > out.txt
```

- `nix edit` opens the file that defines a package in `$EDITOR`. With `echo` as the editor, it prints the path instead. The file is read-only: it's for looking.
- Next to it are the package's patches.
- `nix eval --raw nixpkgs#tinyfx.meta.position` gives `FILE:LINE`. The line is usually the one of `meta.description`, not the top of the definition.
- `--inputs-from ./app` picks the nixpkgs that `app` pins. Without it you read the registry's, where the package may differ.

**Remember:** `nix edit nixpkgs#PKG` opens the file that defines a package.
