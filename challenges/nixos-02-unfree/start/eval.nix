# Run: nix-instantiate --eval --strict eval.nix
let
  system = import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; };
  pkgs = system.pkgs;
in
{
  unrar = pkgs.unrar.meta.available;
  rar = pkgs.rar.meta.available;
}
