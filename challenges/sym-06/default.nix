{
  title = "Get rid of a zombie process";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.spawner = {
      wantedBy = [ "multi-user.target" ];
      script = "sleep 0.1 & exec sleep infinity";
    };
  };
}
