{
  title = "Give files to a uid with no account";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        mkdir -p /srv/ci/cache /srv/ci/logs
        echo build > /srv/ci/run.sh
        echo old > /srv/ci/logs/last.log
      '';
    };
  };
}
