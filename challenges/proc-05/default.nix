{
  title = "Find what listens on a port";
  difficulty = "easy";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.metricsd = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig.ExecStart = "${pkgs.runCommand "metricsd" { } "mkdir -p $out/bin; cp ${pkgs.netcat-openbsd}/bin/nc $out/bin/metricsd"}/bin/metricsd -lk 8080";
    };
  };
}
