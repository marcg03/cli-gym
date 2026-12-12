{
  title = "Show a file to a service at another path";
  difficulty = "medium";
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


        [Install]
        WantedBy=multi-user.target
      '';
    };
    enable = [ "app.service" ];
    config = { systemd.tmpfiles.rules = [ "d /srv/conf 0755 root root -" "f /srv/conf/app.conf 0644 root root - port=8080" ]; };
  };
}
