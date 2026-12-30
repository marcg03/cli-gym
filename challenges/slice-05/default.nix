{
  title = "Give several services one shared memory limit";
  difficulty = "easy";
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
    };
    enable = [ "report.service" "backup.service" ];
  };
}
