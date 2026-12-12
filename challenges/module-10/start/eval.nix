# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
in (lib.evalModules { modules = [ ./options.nix ./cuda.nix ./common.nix ]; }).config.substituters
