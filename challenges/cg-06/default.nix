{
  title = "Find why a service is slow";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.worker = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      serviceConfig.ExecStart = "${pkgs.bash}/bin/bash -c 'while :; do :; done'";
      serviceConfig.CPUQuota = "3%";
    };
  };
}
