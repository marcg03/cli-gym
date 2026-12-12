{
  title = "Find the best sandboxed service";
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
        DynamicUser=yes
        PrivateNetwork=yes
        ProtectSystem=strict
        ProtectHome=yes
        PrivateDevices=yes
        ProtectKernelTunables=yes
        ProtectKernelModules=yes
        ProtectControlGroups=yes
        RestrictNamespaces=yes
        SystemCallFilter=@system-service
        CapabilityBoundingSet=

        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "app.service" ];
  };
}
