# Run: nix-instantiate --eval --strict eval.nix
let
  system = import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; };
in

  {
    autoOptimise = system.config.nix.settings.auto-optimise-store;
  }
