{
  title = "Fix a service that can't start its workers";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.pool = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.writeShellScript "pool" "for i in $(${pkgs.coreutils}/bin/seq 10); do ${pkgs.coreutils}/bin/sleep infinity & done; wait"}";
        TasksMax = 5;
      };
    };
  };
}
