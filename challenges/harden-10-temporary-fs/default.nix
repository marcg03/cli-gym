{
  title = "Mount an empty folder over a path for a service";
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
    config = { systemd.tmpfiles.rules = [ "f /srv/notes.txt 0644 root root - x" ]; };
  };
}
