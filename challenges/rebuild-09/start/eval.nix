# Run: nix-instantiate --eval --strict eval.nix
let
  lib = import <nixpkgs/lib>;
  c = (import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; }).config;
  unit = c.boot.initrd.systemd.services.gym-hello or { };
in
{
  failedAssertions = map (a: a.message) (lib.filter (a: !a.assertion) c.assertions);
  wanted = lib.elem "initrd.target" (unit.wantedBy or [ ]);
  runs = lib.hasInfix "echo gym stage 1" (unit.script or "");
}
