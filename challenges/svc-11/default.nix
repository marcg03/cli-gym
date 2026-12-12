{
  title = "Disable and stop in one command";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "telemetry.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "telemetry" "while :; do sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "telemetry.service" ];
  };
}
