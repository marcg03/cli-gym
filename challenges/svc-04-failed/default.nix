{
  title = "List failed services";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.reports = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      serviceConfig.ExecStart = "${pkgs.writeShellScriptBin "reports" "echo \"reports: no database\"; exit 1"}/bin/reports";
      serviceConfig.Type = "oneshot";
    };
  };
}
