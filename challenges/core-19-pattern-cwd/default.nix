{
  title = "Send cores to a folder";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  tools = p: [ p.gdb ];
  machine = import ../../lib/core-drill.nix {
    coredump = false;
    programs = { ledger = ../../lib/core/ledger.c; };
    units = _: {
      "ledger.service" = ''
        [Unit]
        Description=Post the ledger entries
        StartLimitIntervalSec=0

        [Service]
        ExecStart=/opt/ledger/ledger
        User=ledger
        WorkingDirectory=/
        LimitCORE=infinity
        Restart=always
        RestartSec=5

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "ledger.service" ];
    config = {
      users.users.ledger = { isSystemUser = true; group = "ledger"; };
      users.groups.ledger = { };
      systemd.tmpfiles.rules = [ "d /var/crash 1777 root root -" ];
    };
  };
}
