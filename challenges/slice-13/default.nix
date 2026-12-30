{
  title = "Fix a service killed without a limit of its own";
  difficulty = "medium";
  kind = "react";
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
        MemoryMax=64M
      '';
      "cruncher.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.python3Minimal}/bin/python3 -c 'import time; b = bytearray(100 << 20); open("/run/cruncher/loaded", "w"); time.sleep(1e9)'
        Slice=batch.slice
        RuntimeDirectory=cruncher

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "cruncher.service" ];
  };
}
