{
  title = "Start a masked service";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "lockd.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "lockd" "while :; do sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    config = { lib, ... }: { system.activationScripts.maskLockd = lib.stringAfter [ "systemdDrill" ] ''
      # The mask takes lockd's place in /etc, so the real unit goes below it, in /run.
      mkdir -p /run/systemd/system
      mv /etc/systemd/system/lockd.service /run/systemd/system/
      ln -s /dev/null /etc/systemd/system/lockd.service
    ''; };
  };
}
