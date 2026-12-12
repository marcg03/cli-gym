`nix eval --impure --expr 'let pkgs = import <nixpkgs>; in pkgs.hello.version'`
fails with `expected a set but found a function`. Fix the expression (still
with `--expr`) and save hello's version to `out.txt`, as plain text.

