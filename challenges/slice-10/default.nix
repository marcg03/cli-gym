{
  title = "Find the slice using the most memory";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "web.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.python3Minimal}/bin/python3 -c 'import time; b = bytearray(60 << 20); time.sleep(1e9)'
        Slice=front.slice

        [Install]
        WantedBy=multi-user.target
      '';
      "report.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.python3Minimal}/bin/python3 -c 'import time; b = bytearray(45 << 20); time.sleep(1e9)'
        Slice=batch.slice

        [Install]
        WantedBy=multi-user.target
      '';
      "backup.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.python3Minimal}/bin/python3 -c 'import time; b = bytearray(45 << 20); time.sleep(1e9)'
        Slice=batch.slice

        [Install]
        WantedBy=multi-user.target
      '';
      "db.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.python3Minimal}/bin/python3 -c 'import time; b = bytearray(20 << 20); time.sleep(1e9)'
        Slice=data.slice

        [Install]
        WantedBy=multi-user.target
      '';
      "queue.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${pkgs.python3Minimal}/bin/python3 -c 'import time; b = bytearray(20 << 20); time.sleep(1e9)'
        Slice=data.slice

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "web.service" "report.service" "backup.service" "db.service" "queue.service" ];
  };
}
