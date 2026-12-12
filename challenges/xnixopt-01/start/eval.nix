# Run: nix-instantiate --eval --strict eval.nix
let
  system = import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; };
  c = system.config;
in
{
  trim = c.systemd.timers.fstrim.timerConfig.OnCalendar or null;
  optimise = c.systemd.timers.nix-optimise.timerConfig.OnCalendar or null;
}
