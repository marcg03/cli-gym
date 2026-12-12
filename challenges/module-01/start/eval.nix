# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
in (lib.evalModules { modules = [ ./greeting.nix ]; }).config.greeting
