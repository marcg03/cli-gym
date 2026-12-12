{
  title = "List what a unit pulls in";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ../../lib/drill-check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "greeter.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "greeter" "while :; do sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "greeter.service" ];
  };
}
