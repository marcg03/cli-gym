{
  title = "List the timers";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "db-dump.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "db-dump" "echo dumped"}
        Type=oneshot
      '';
      "nightly.timer" = ''
        [Unit]
        Description=nightly

        [Timer]
        OnCalendar=*-*-* 03:30:00
        Unit=db-dump.service

        [Install]
        WantedBy=timers.target
      '';
    };
    enable = [ "nightly.timer" ];
  };
}
