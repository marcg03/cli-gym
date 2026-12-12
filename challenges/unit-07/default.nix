{
  title = "Start one service after another";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "app.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "app" "while :; do sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
      "db.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "db" "while :; do sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
  };
}
