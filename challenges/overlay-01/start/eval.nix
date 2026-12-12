# Run: nix-instantiate --eval --strict eval.nix
let pkgs = import <nixpkgs> { overlays = [ (import ./overlay.nix) ]; };
in pkgs.greet.name
