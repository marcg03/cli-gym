# Run: nix-instantiate --eval --strict eval.nix
let
  lib = import <nixpkgs/lib>;
  # What a flake passes as self, cut down to one attribute.
  self = { rev = "e2a50d0"; };
in
(lib.evalModules {
  modules = [ ./revision.nix ];
}).config.revision
