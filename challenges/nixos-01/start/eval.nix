# The whole NixOS system of configuration.nix, as lib.nixosSystem would build it.
import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; }
