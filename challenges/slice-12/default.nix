{
  title = "Find why a service ignores its new slice";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "report.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.coreutils}/bin/sleep infinity

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "report.service" ];
    config = { pkgs, ... }: {
      systemd.services.gym-world = {
        wantedBy = [ "multi-user.target" ];
        after = [ "report.service" ];
        before = [ "getty.target" ];
        serviceConfig.Type = "oneshot";
        script = ''
          mkdir -p /etc/systemd/system/report.service.d
          printf '[Service]\nSlice=batch.slice\n' > /etc/systemd/system/report.service.d/slice.conf
          ${pkgs.systemd}/bin/systemctl daemon-reload
        '';
      };
    };
  };
}
