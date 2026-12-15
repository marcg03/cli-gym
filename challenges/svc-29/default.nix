{
  title = "Limit a service's memory until the next boot";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "worker.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "worker" "while :; do sleep 1 & wait; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "worker.service" ];
  };
}
