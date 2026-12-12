{
  title = "Restart a service when it crashes";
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
        ExecStart=${script "flaky" "if [ -e /run/flaky.ran ]; then exec sleep infinity; fi; touch /run/flaky.ran; exit 1"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "flaky.service" ];
  };
}
