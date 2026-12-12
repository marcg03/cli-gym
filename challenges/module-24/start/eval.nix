# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
  in (lib.evalModules { modules = [ ./site.nix ./motd.nix ]; }).config.motd
