{
  title = "Read a service's exposure score";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = import ../../lib/systemd-drill.nix {
    units = { pkgs, script }: {
      "app.service" = ''
        [Unit]
        Description=drill service

        [Service]
        ExecStart=${script "app" (builtins.readFile ./app.sh)}
        PrivateTmp=yes
        ProtectSystem=full
        NoNewPrivileges=yes

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "app.service" ];
  };
}
