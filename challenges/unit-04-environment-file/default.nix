{
  title = "Load a service's variables from a file";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "report.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "report" "while :; do echo \"$DB_HOST\" > /run/report.txt; sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "report.service" ];
  };
}
