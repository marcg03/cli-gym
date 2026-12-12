{
  title = "Load a changed unit file";
  difficulty = "medium";
  kind = "react";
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
        ExecStart=${script "greeter-v1" "while :; do echo v1 > /run/greeter.txt; sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
      "change-greeter.service" = ''
        [Unit]
        Description=drill service
        After=greeter.service

        [Service]
        ExecStart=${script "change-greeter" "sed -i s/greeter-v1/greeter-v2/g /etc/systemd/system/greeter.service"}
        Type=oneshot

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "greeter.service" "change-greeter.service" ];
  };
}
