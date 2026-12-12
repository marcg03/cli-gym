{
  title = "Ask whether services run";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "alpha.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "alpha" "while :; do sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
      "beta.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "beta" "while :; do sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
      "gamma.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "gamma" "exit 1"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "alpha.service" "gamma.service" ];
  };
}
