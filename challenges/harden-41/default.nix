{
  title = "Give a locked-down service back one power";
  difficulty = "medium";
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
        CapabilityBoundingSet=CAP_NET_BIND_SERVICE

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "app.service" ];
    config = { systemd.tmpfiles.rules = [ "d /srv/data 0755 root root -" "f /srv/data/f 0644 root root -" ]; };
  };
}
