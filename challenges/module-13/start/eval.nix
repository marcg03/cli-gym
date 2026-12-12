# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
in (lib.evalModules { modules = [ ./sites.nix ./hosts.nix ]; }).config.sites
