{
  title = "Run a timer's job now";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "cleanup.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "cleanup" "touch /run/cleanup.ran"}
        Type=oneshot
      '';
      "cleanup.timer" = ''
        [Timer]
        OnCalendar=*-*-* 04:00:00

        [Install]
        WantedBy=timers.target
      '';
    };
    enable = [ "cleanup.timer" ];
  };
}
