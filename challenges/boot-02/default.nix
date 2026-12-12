{
  title = "Start a service whose dependency fails";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.db = {
      serviceConfig = { Type = "oneshot"; RemainAfterExit = true; };
      script = "test -f /etc/db.conf || { echo 'db: /etc/db.conf missing' >&2; exit 1; }";
    };
    systemd.services.app = {
      wantedBy = [ "multi-user.target" ];
      requires = [ "db.service" ];
      after = [ "db.service" ];
      serviceConfig.ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
    };
  };
}
