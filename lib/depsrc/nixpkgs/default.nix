# What `import <nixpkgs> { }` calls, as in the real one: a function from settings
# to the package set.
{ overlays ? [ ], ... }@args:
import @NIXPKGS@ (args // { overlays = [ (import ./overlay.nix) ] ++ overlays; })
