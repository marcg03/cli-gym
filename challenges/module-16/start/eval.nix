# Run: nix-instantiate --eval --strict eval.nix
let
  lib = import <nixpkgs/lib>;
  system = modules: (lib.evalModules { modules = [ ./options.nix ] ++ modules; }).config.hostName;
in
{
  installer = system [ ./installer/configuration.nix ];
}
