{
  title = "Undo local changes to a unit";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  init = ./init.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "greeter.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "greeter" "while :; do sleep 1 & wait; done"}
        Environment=GREETING=hello

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "greeter.service" ];
  };
}
