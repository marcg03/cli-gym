# Run: nix-instantiate --eval --strict eval.nix
let
  system = import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; };
in

  {
    limit = system.config.boot.loader.systemd-boot.configurationLimit;
  }
