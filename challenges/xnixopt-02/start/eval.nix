# Run: nix-instantiate --eval --strict eval.nix
let
  system = import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; };
  c = system.config;
in
c.systemd.timers.report.timerConfig.OnCalendar or null
