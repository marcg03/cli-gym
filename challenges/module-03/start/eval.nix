# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
in (lib.evalModules { modules = [ ./unfree.nix ./nvidia.nix ./gaming.nix ]; }).config.allowUnfreeList
