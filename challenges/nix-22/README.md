# Answer: Pass an argument to a Nix file

```sh
nix eval --raw -f greet.nix greeting --argstr name Marc --argstr punctuation '!'
```

- When the file's value is a function, the CLI calls it to reach
  `greeting` (auto-calling): each argument from `--argstr NAME STRING` or
  `--arg NAME EXPR` (`--arg n 3`, `--arg pkgs 'import <nixpkgs> {}'`),
  the rest from their defaults. Same for nix-build, nix-instantiate,
  nix-shell and nix-env with a file. Flakes take no arguments.

**Remember:** `--argstr NAME STRING`, `--arg NAME EXPR`.
