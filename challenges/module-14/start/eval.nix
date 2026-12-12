# Run: nix-instantiate --eval --strict eval.nix
let
  lib = import <nixpkgs/lib>;
  host = extra: (lib.evalModules { modules = [ ./options.nix ./restic.nix extra ]; }).config;
in
{
  off = (host { }).timers;
  on = (host { backup.enable = true; }).timers;
}
