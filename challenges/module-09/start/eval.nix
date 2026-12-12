# Run: nix-instantiate --eval --strict eval.nix
let
  lib = import <nixpkgs/lib>;
  host = extra: (lib.evalModules { modules = [ ./options.nix ./nebula.nix extra ]; }).config;
  show = c: { inherit (c) listenPort lighthouses allowedUDPPorts; };
in
{
  laptop = show (host { });
  vps = show (host { isLighthouse = true; });
}
