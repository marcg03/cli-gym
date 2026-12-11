{
  title = "Read a file your group may read";
  difficulty = "medium";
  kind = "react";
  task = ./task.md;
  answer = ./README.md;
  check = ./check.sh;
  solution = ./solution.sh;
  machine = { pkgs, ... }: {
    users.groups.devs = { };
    users.users.alice = { isNormalUser = true; extraGroups = [ "devs" ]; };
    users.users.bob.isNormalUser = true;
    systemd.services.gym-world = {
      wantedBy = [ "multi-user.target" ];
      after = [ "gym-setup.service" ];
      before = [ "getty.target" ];
      path = with pkgs; [ coreutils ];
      serviceConfig.Type = "oneshot";
      script = ''
        echo "Q3 numbers" > /srv/report.txt
        chown alice:devs /srv/report.txt
        chmod 0060 /srv/report.txt
      '';
    };
  };
}
