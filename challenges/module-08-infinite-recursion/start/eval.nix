# Run: nix-instantiate --eval --strict eval.nix
let
  lib = import <nixpkgs/lib>;
  host = extra: (lib.evalModules { modules = [ ./options.nix ./nebula.nix extra ]; }).config.allowedUDPPorts;
in
{
  laptop = host { };
  vps = host { isLighthouse = true; };
}
