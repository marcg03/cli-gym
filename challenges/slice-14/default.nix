{
  title = "Fix a CPU priority that has no effect";
  difficulty = "hard";
  kind = "react";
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
        CPUWeight=1000

        [Install]
        WantedBy=multi-user.target
      '';
      "noise.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "noise" "while :; do :; done"}
        Slice=batch.slice

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "api.service" "noise.service" ];
  };
}
