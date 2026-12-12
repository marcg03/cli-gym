# Run: nix-instantiate --eval --strict eval.nix
let
  system = import <nixpkgs/nixos/lib/eval-config.nix> { modules = [ ./configuration.nix ]; };
in

  {
    timer = system.config.systemd.timers.nix-gc.timerConfig.OnCalendar or null;
    olderThan14d = builtins.match ".*--delete-older-than 14d.*"
      (system.config.systemd.services.nix-gc.script or "") != null;
  }
