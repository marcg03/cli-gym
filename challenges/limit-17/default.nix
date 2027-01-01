{
  title = "Fix a limited command that only runs once";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = import ../../lib/limit-drill.nix {
    config = { pkgs, ... }: {
      systemd.services.gym-world = {
        wantedBy = [ "multi-user.target" ];
        before = [ "getty.target" ];
        serviceConfig = { Type = "oneshot"; RemainAfterExit = true; KillMode = "process"; };
        path = [ pkgs.systemd pkgs.util-linux ];
        script = ''
          cd /run
          systemd-run --scope -u build -p RuntimeMaxSec=1 sleep 20 || true
        '';
      };
    };
  };
}
