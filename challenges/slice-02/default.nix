{
  title = "List the slices in use";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "worker.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.coreutils}/bin/sleep infinity
        Slice=batch.slice

        [Install]
        WantedBy=multi-user.target
      '';
      "api.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.coreutils}/bin/sleep infinity
        Slice=customers.slice

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "worker.service" "api.service" ];
  };
}
