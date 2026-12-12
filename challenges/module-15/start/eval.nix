# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
in (lib.evalModules { modules = [ ./options.nix ./xandikos.nix ]; }).config.xandikos
