{
  title = "Forbid a service from starting";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "printer.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "printer" "while :; do sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
  };
}
