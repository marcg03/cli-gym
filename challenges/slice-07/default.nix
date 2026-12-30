{
  title = "Put a service in a slice inside another";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "batch.slice" = ''
        [Unit]
        Description=batch work

        [Slice]
        MemoryMax=200M
      '';
      "dump.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.coreutils}/bin/sleep infinity

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "dump.service" ];
  };
}
