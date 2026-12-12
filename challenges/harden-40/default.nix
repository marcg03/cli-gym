{
  title = "Let a dynamic user keep its data";
  difficulty = "medium";
  kind = "react";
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
        DynamicUser=yes

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "app.service" ];
  };
}
