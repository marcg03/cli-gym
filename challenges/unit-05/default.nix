{
  title = "Run a service as another user";
  difficulty = "medium";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "worker.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "worker" "while :; do sleep 1; done"}

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "worker.service" ];
    config = { users.users.alice.isNormalUser = true; };
  };
}
