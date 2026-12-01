{
  title = "Send a signal to a service";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "dumper.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "dumper" "trap 'date > /run/dump.txt' USR1; while :; do sleep 1 & wait; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "dumper.service" ];
  };
}
