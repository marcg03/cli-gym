{
  title = "Share the CPU between two slices";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "api.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "api" "while :; do :; done"}
        Slice=customers.slice

        [Install]
        WantedBy=multi-user.target
      '';
      "report.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "report" "while :; do :; done"}
        Slice=batch.slice

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "api.service" "report.service" ];
  };
}
