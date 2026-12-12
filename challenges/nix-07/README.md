# Answer: Look up a package attribute

```sh
nix eval --raw -f '<nixpkgs>' hello.version > out.txt
```

- `<nixpkgs>` is looked up in the Nix path (`nix-path`, `NIX_PATH`). Any
  attribute of a package can be read: `.version`, `.meta.description`,
  `.meta.license`. With flakes: `nix eval nixpkgs#hello.version`.
- `<nixpkgs>` is a folder whose `default.nix` is a function; `-f` (like
  nix-build) calls a file's top-level function for you, with default
  arguments, to reach the attribute. In Nix code, write `import <nixpkgs> { }`.

**Remember:** `nix eval -f '<nixpkgs>' pkg.attr`.
