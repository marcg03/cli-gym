{
  title = "Find when a service started failing";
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
      environment.JOURNAL_REMOTE = "${pkgs.systemd}/lib/systemd/systemd-journal-remote";
      serviceConfig.Type = "oneshot";
      script = "bash ${../../lib/old-boots.sh} < ${./boots.txt}";
    };
  };
}
