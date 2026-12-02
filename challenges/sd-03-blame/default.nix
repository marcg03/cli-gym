{
  title = "Find what slowed the boot";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "slow.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "slow" "sleep 4"}
        Type=oneshot

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "slow.service" ];
  };
}
