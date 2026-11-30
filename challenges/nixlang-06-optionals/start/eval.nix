# Run: nix-instantiate --eval --strict eval.nix
let lib = import <nixpkgs/lib>;
in [ (import ./nebula.nix { inherit lib; isLighthouse = true; }) (import ./nebula.nix { inherit lib; isLighthouse = false; }) ]
