{
  title = "Find what depends on a unit";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "db.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "db" "while :; do sleep 1 & wait; done"}

        [Install]
        WantedBy=multi-user.target
      '';
      "app.service" = ''
        [Unit]
        Description=drill service
        Requires=db.service
        After=db.service

        [Service]
        ExecStart=${script "app" "while :; do sleep 1 & wait; done"}

        [Install]
        WantedBy=multi-user.target
      '';
      "report.service" = ''
        [Unit]
        Description=drill service
        Wants=db.service

        [Service]
        ExecStart=${script "report" "while :; do sleep 1 & wait; done"}

        [Install]
        WantedBy=multi-user.target
      '';
      "mailer.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "mailer" "while :; do sleep 1 & wait; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "db.service" "app.service" "report.service" "mailer.service" ];
  };
}
