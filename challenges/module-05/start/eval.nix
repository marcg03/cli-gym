# Run: nix-instantiate --eval --strict eval.nix
let
  lib = import <nixpkgs/lib>;
  host = modules: (lib.evalModules { modules = [ ./options.nix ./common.nix ] ++ modules; }).config.timeZone;
in
{
  laptop = host [ ];
  vps = host [ ./vps.nix ];
}
