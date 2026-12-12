{
  title = "Let a service bind a low port";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.web = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      serviceConfig = {
        User = "web";
        ExecStart = "${pkgs.python3Minimal}/bin/python3 -m http.server 80";
      };
    };
    users.users.web = { isSystemUser = true; group = "web"; };
    users.groups.web = { };
  };
}
