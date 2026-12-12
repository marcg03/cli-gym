{
  title = "Show a service one file of /root";
  difficulty = "hard";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "app.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "app" (builtins.readFile ./app.sh)}
        ProtectHome=yes
        Restart=on-failure
        RestartSec=2

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "app.service" ];
    config = { systemd.tmpfiles.rules = [ "f /root/app.conf 0644 root root - port=8080" ]; };
  };
}
