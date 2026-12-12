{
  title = "Reload a service without restarting it";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  start = ./start;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "greeter.service" = ''
        [Unit]
        Description=drill service
        After=gym-setup.service

        [Service]
        ExecStart=${script "greeter" "load() { msg=$(cat /root/greeter.conf); }; load; trap load HUP; [ -e /run/greeter.pid ] || echo $$ > /run/greeter.pid; while :; do echo \"$msg\" > /run/greeter.txt; sleep 1 & wait; done"}
        ExecReload=${pkgs.coreutils}/bin/kill -HUP $MAINPID

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "greeter.service" ];
  };
}
