# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
  in (lib.evalModules { modules = [ ./vendor.nix ./host.nix ]; }).config.port
