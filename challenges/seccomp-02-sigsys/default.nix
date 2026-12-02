{
  title = "Fix a service killed by its syscall filter";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.worker = {
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
        SystemCallFilter = [ "~@reboot @swap @mount clock_nanosleep nanosleep" ];
      };
    };
  };
}
