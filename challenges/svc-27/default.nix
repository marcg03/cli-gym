{
  title = "Restart only the services that are running";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "alpha.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "alpha" "while :; do sleep 1 & wait; done"}

        [Install]
        WantedBy=multi-user.target
      '';
      "beta.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "beta" "while :; do sleep 1 & wait; done"}
      '';
    };
    enable = [ "alpha.service" ];
  };
}
