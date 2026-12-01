{
  title = "Run a one-time job as a service";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "setup.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "setup" "touch /run/setup.done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "setup.service" ];
  };
}
