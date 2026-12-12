{
  title = "Change a unit without editing it";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "greeter.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "greeter" "while :; do echo \"$GREETING\" > /run/greeter.txt; sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "greeter.service" ];
  };
}
