{
  title = "Apply a sandbox setting that does nothing";
  difficulty = "easy";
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


        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "app.service" ];
    config = { pkgs, ... }: {
      systemd.services.gym-world = {
        wantedBy = [ "multi-user.target" ];
        after = [ "app.service" ];
        before = [ "getty.target" ];
        serviceConfig.Type = "oneshot";
        script = ''
          mkdir -p /etc/systemd/system/app.service.d
          printf '[Service]\nPrivateTmp=yes\n' > /etc/systemd/system/app.service.d/private.conf
        '';
      };
    };
  };
}
