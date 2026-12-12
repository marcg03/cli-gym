# Run: nix-instantiate --eval --strict eval.nix
let
  lib = import <nixpkgs/lib>;
  base = { lib, ... }: { options.gitConfig = lib.mkOption { type = lib.types.str; }; };
in (lib.evalModules { modules = [ base ./git.nix ]; }).config.gitConfig
