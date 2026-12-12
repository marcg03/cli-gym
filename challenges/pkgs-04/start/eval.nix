# Run: nix eval --impure --file eval.nix
let
  lib = import <nixpkgs/lib>;
  base = self: { greeting = "hello"; banner = "*** ${self.greeting} ***"; };
  overlays = [ (import ./banner.nix) (import ./greeting.nix) ];
in (lib.fix (lib.extends (lib.composeManyExtensions overlays) base)).banner
