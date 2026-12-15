{
  title = "Clear a service's failed state";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "flaky.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "flaky" "echo cannot reach db; exit 1"}
        Type=oneshot

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "flaky.service" ];
  };
}
