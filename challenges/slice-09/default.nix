{
  title = "List every process under a slice";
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
        ExecStart=${script "report" "sleep infinity & sleep infinity & wait"}
        Slice=batch.slice

        [Install]
        WantedBy=multi-user.target
      '';
      "backup.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.coreutils}/bin/sleep infinity
        Slice=batch.slice

        [Install]
        WantedBy=multi-user.target
      '';
      "resize.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.coreutils}/bin/sleep infinity
        Slice=batch-images.slice

        [Install]
        WantedBy=multi-user.target
      '';
      "api.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.coreutils}/bin/sleep infinity

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "report.service" "backup.service" "resize.service" "api.service" ];
  };
}
